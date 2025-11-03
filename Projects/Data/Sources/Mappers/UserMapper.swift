//
//  UserMapper.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain

extension UserDTO {
    func toDomain() -> User {
        User(id: id, name: name, token: token)
    }
}
