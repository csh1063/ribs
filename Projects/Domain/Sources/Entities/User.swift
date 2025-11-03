//
//  User.swift
//  Domain
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public struct User {
    public let id: String
    public let name: String
    public let token: String

    public init(id: String, name: String, token: String) {
        self.id = id
        self.name = name
        self.token = token
    }
}
