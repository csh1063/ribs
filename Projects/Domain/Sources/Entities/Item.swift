//
//  Item.swift
//  Domain
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public struct Item {
    public let id: Int
    public let title: String
    public let description: String

    public init(id: Int, title: String, description: String) {
        self.id = id
        self.title = title
        self.description = description
    }
}
