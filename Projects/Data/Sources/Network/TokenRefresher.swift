//
//  TokenRefresher.swift
//  Data
//
//  Created by sanghyeon on 12/11/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RxSwift
import RxCocoa
import Domain
import Foundation

public final class TokenRefresher {

    private let tokenRepository: TokenRepository
    private let authService: AuthService

    /// 동시성 제어
    private let lock = NSLock()
    private var isRefreshing = false

    /// 현재 refresh를 기다리는 요청들
    private let refreshSubject = PublishSubject<Void>()

    /// retry 제한
    private let maxRetryCount = 3

    /// 로그아웃 이벤트 (AppCoordinator 등에서 구독)
    public let forceLogout = PublishRelay<Void>()

    public init(
        tokenRepository: TokenRepository,
        authService: AuthService
    ) {
        self.tokenRepository = tokenRepository
        self.authService = authService
    }

    /// 외부에서 호출하는 entry point
    public func refreshToken() -> Completable {
        return Completable.deferred { [weak self] in
            guard let self else {
                return .error(NetworkError.unkownedError)
            }

            self.lock.lock()
            defer { self.lock.unlock() }

            // 이미 refresh 중이면 → 결과만 기다림
            if self.isRefreshing {
                return self.refreshSubject
                    .take(1)
                    .ignoreElements()
                    .asCompletable()
            }

            // 새 refresh 시작
            self.isRefreshing = true

            return self.performRefresh()
                .do(
                    onError: { [weak self] error in
                        self?.finishRefresh(success: false, error: error)
                    }, onCompleted: { [weak self] in
                        self?.finishRefresh(success: true)
                    }
                )
        }
    }
}

private extension TokenRefresher {

    func performRefresh() -> Completable {
        tokenRepository.getRefreshToken()
            .flatMap { refreshToken -> Single<AuthTokenDTO> in
                guard let refreshToken else {
                    return Single.error(NetworkError.unauthorized)
                }
                return self.authService.refresh(refreshToken)
            }
            .flatMapCompletable { [weak self] newToken in
                guard let self else {
                    return .error(NetworkError.unkownedError)
                }

                return Completable.concat([
                    self.tokenRepository.saveAccessToken(newToken.accessToken),
                    self.tokenRepository.saveRefreshToken(newToken.refreshToken)
                ])
            }
            .retry(self.maxRetryCount)
    }

    func finishRefresh(success: Bool, error: Error? = nil) {
        lock.lock()
        isRefreshing = false
        lock.unlock()

        if success {
            refreshSubject.onNext(())
        } else {
            refreshSubject.onError(error ?? NetworkError.unauthorized)
            forceLogout.accept(())
        }
    }
}
