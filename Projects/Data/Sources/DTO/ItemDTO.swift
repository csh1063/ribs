//
//  ItemDTO.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

struct ItemDTO: Decodable {
    let id: Int
    let title: String
    let description: String
}
