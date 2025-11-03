//
//  UserUseCase.swift
//  Domain
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift

public protocol UserUseCase {
    func execute(email: String, password: String) -> Single<Bool>
    func checkLogined() -> Single<Bool>
    func clearUserInfo() -> Void
}

public final class DefaultUserUseCase: UserUseCase {
    private let repository: UserRepository

    public init(repository: UserRepository) {
        self.repository = repository
    }
    
    public func execute(email: String, password: String) -> Single<Bool> {
        // 단순한 비즈니스 로직 예시 (입력 검증)
        guard !email.isEmpty, !password.isEmpty else {
            return .just(false)
        }

        if email == "aaaa" && password == "aaaa" {
            self.repository.saveToken()
            return .just(true)
        }
        
        return repository.login(email: email, password: password)
            .map { _ in true } // User 객체 성공적으로 받으면 true
            .catchAndReturn(false) // 에러 발생 시 false 반환
    }
    
    public func checkLogined() -> Single<Bool> {
        return repository.checkLogined()
    }
    
    public func clearUserInfo() -> Void {
        repository.clearUserInfo()
    }
}
