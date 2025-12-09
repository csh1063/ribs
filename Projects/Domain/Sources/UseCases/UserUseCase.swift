//
//  UserUseCase.swift
//  Domain
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift

public protocol UserUseCase {
    func login(id: String, pw: String) -> Single<User>
    func profile() -> Single<User>
    func resetSession() -> Completable
}

public final class DefaultUserUseCase: UserUseCase {
    let repository: UserRepository
    
    public init(repository: UserRepository) {
        self.repository = repository
    }
    
    public func login(id: String, pw: String) -> Single<User> {
        repository.login(id: id, pw: pw)
    }
    
    public func profile() -> Single<User> {
        repository.fetchProfile()
    }
    
    public func resetSession() -> Completable {
        repository.resetSession()
    }
}
