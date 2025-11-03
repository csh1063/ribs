//
//  UserDTO.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

struct UserDTO: Decodable {
    let id: String
    let name: String
    let token: String
}
