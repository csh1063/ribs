//
//  UserRepository.swift
//  Domain
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RxSwift

public protocol UserRepository {
    func login(id: String, pw: String) -> Single<User>
    func fetchProfile() -> Single<User>
    func resetSession() -> Completable
}
