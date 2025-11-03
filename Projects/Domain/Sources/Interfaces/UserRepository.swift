//
//  UserRepository.swift
//  Domain
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift

public protocol UserRepository {
    func login(email: String, password: String) -> Single<User>
    func fetchCurrentUser() -> Single<User?>
    func checkLogined() -> Single<Bool>
    func clearUserInfo()
    
    func saveToken()
}
