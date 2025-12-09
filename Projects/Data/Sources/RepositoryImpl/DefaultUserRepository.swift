//
//  DefaultUserRepository.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RxSwift
import Domain

public final class DefaultUserRepository: UserRepository {
    private let apiService: APIServiceProtocol

    public init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }

    public func login(email: String, password: String) -> Single<User> {
        return apiService
            .request(.login(email: email, password: password), type: UserDTO.self)
            .map { $0.toDomain() }
    }

    public func fetchCurrentUser() -> Single<User?> {
        // 더미 예시로 token 캐싱 등은 생략
        return Single.just(nil)
    }
    
    public func checkLogined() -> Single<Bool> {
        return Single.just(SessionManager.shared.isLoggedIn)
    }
    
    public func clearUserInfo() {
        SessionManager.shared.clear()
    }
    
    public func saveToken() {
        SessionManager.shared.save(token: "aaaa")
    }
}
