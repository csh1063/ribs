//
//  DefaultUserRepository.swift
//  Data
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import RxSwift

public final class DefaultUserRepository: UserRepository {
    private let service: UserService
    private let tokenRepository: TokenRepository
    
    public init(service: UserService, tokenRepository: TokenRepository) {
        self.service = service
        self.tokenRepository = tokenRepository
    }
    
    public func login(id: String, pw: String) -> Single<User> {
        service.postLogin(id: id, pw: pw)
            .flatMap { [weak self] result -> Single<User> in
                
                guard let self else {
                    return .error(NetworkError.unkownedError)
                }
                
                let saveToken = Completable.concat([
                    self.tokenRepository.saveAccessToken(result.accessToken),
                    self.tokenRepository.saveRefreshToken(result.refreshToken)
                ])
                
                return saveToken.andThen(self.fetchProfile())
            }
    }
    
    public func fetchProfile() -> Single<User> {
        service.getProfile()
            .map({ $0.toUser() })
            .do { user in
                SessionManager.shared.set(user: user)
            }
    }
    
    public func resetSession() -> Completable {
        tokenRepository.resetToken()
                .do(onCompleted: {
                    SessionManager.shared.clear()
                })
    }
}
