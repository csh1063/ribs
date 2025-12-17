//
//  AppComponent.swift
//  App
//
//  Created by sanghyeon on 10/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import RIBs
import Domain
import Data
import Flow

final class AppComponent: RootDependency {

    // DI Container Elements
    let tokenRepository: TokenRepository
    private let providerFactory: ProviderFactory
    private let plainExecutor: PlainNetworkExecutor

    // Repositories exposed to RIBs
    var splashRepository: SplashRepository { repositoryFactory.makeSplashRepository() }
    var userRepository: UserRepository { repositoryFactory.makeUserRepository() }
    var postRepository: PostRepository { repositoryFactory.makePostRepository() }

    // MARK: - Lazy properties for circular dependencies

    lazy var tokenRefresher: TokenRefresher = {
        TokenRefresher(tokenRepository: tokenRepository, authService: authService)
    }()

    private lazy var authService: AuthService = {
        AuthService(executor: plainExecutor)
    }()

    private lazy var executor: DefaultNetworkExecutor = {
        DefaultNetworkExecutor(
            providerFactory: providerFactory,
            tokenRefresher: tokenRefresher)
    }()
    
    private lazy var serviceFactory = ServiceFactory(executor: executor)
    private lazy var repositoryFactory = RepositoryFactory(
        tokenRepo: tokenRepository,
        serviceFactory: serviceFactory
    )

    // MARK: - Initialization

    init() {
        self.tokenRepository = DefaultTokenRepository()
        self.providerFactory = ProviderFactory(tokenRepository: tokenRepository)
        self.plainExecutor = PlainNetworkExecutor(providerFactory: providerFactory)
    }
}
