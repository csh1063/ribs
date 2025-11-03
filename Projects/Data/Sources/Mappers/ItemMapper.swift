//
//  ItemMapper.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain

extension ItemDTO {
    func toDomain() -> Item {
        Item(id: id, title: title, description: description)
    }
}
