//
//  TokenRepository.swift
//  Data
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift
import Domain

public protocol TokenRepository {
    func getAccessToken() -> String?
    func getRefreshToken() -> Single<String?>
    func saveAccessToken(_ token: String) -> Completable
    func saveRefreshToken(_ token: String) -> Completable
    func resetToken() -> Completable
}

public final class DefaultTokenRepository: TokenRepository {
    private let keychain = KeychainHelper.shared

    public init() {}
    
    public func getAccessToken() -> String? {
        return self.keychain.read("accessToken")
    }
    
    public func getRefreshToken() -> Single<String?> {
        return Single<String?>.create { [weak self] single in
            let value = self?.keychain.read("refreshToken")
            single(.success(value))
            return Disposables.create()
        }
    }

    public func saveAccessToken(_ token: String) -> Completable {
        return Completable.create { [weak self] completable in
            let success = self?.keychain.save(token, key: "accessToken")
            if success == true {
                completable(.completed)      // 성공 완료
            } else {
                completable(.error(TokenError.saveError))   // 실패
            }
            return Disposables.create()
        }
    }
    
    public func saveRefreshToken(_ token: String) -> Completable {
        return Completable.create { [weak self] completable in
            let success = self?.keychain.save(token, key: "refreshToken")
            if success == true {
                completable(.completed)      // 성공 완료
            } else {
                completable(.error(TokenError.saveError))   // 실패
            }
            return Disposables.create()
        }
    }
    
    public func resetToken() -> Completable {
        return Completable.create { [weak self] completable in
            
            let accessSuccess = self?.keychain.delete("accessToken")
            let refreshSuccess = self?.keychain.delete("refreshToken")

            if accessSuccess == true && refreshSuccess == true{
                completable(.completed)      // 성공 완료
            } else {
                completable(.error(TokenError.deleteError))   // 실패
            }
            return Disposables.create()
        }
    }
}
