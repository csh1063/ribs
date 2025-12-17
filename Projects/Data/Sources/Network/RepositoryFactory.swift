//
//  RepositoryFactory.swift
//  Data
//
//  Created by sanghyeon on 12/11/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain

public final class RepositoryFactory {

    private let tokenRepo: TokenRepository
    private let serviceFactory: ServiceFactory

    public init(tokenRepo: TokenRepository, serviceFactory: ServiceFactory) {
        self.tokenRepo = tokenRepo
        self.serviceFactory = serviceFactory
    }

    public func makeSplashRepository() -> SplashRepository {
        DefaultSplashRepository(service: serviceFactory.makeSplashService())
    }

    public func makeUserRepository() -> UserRepository {
        DefaultUserRepository(
            service: serviceFactory.makeUserService(),
            tokenRepository: tokenRepo
        )
    }

    public func makePostRepository() -> PostRepository {
        DefaultPostRepository(service: serviceFactory.makePostService())
    }
}
