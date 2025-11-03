//
//  DataDI.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import Domain

public final class DataDI {
    private let apiService: APIServiceProtocol

    public init(stub: Bool = true) {
        self.apiService = APIService(stub: stub)
    }

    public func makeUserRepository() -> UserRepository {
        UserRepositoryImpl(apiService: apiService)
    }

    public func makeItemRepository() -> ItemRepository {
        ItemRepositoryImpl(apiService: apiService)
    }
}
