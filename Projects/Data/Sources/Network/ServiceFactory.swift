//
//  ServiceFactory.swift
//  Data
//
//  Created by sanghyeon on 12/11/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public final class ServiceFactory {

    private let executor: DefaultNetworkExecutor

    public init(executor: DefaultNetworkExecutor) {
        self.executor = executor
    }
    
    public func makeSplashService() -> SplashService {
        return SplashService(excuteor: executor)
    }

    public func makeUserService() -> UserService {
        return UserService(excuteor: executor)
    }

    public func makePostService() -> PostService {
        return PostService(excuteor: executor)
    }

//    private let providerFactory: ProviderFactory
//
//    public init(providerFactory: ProviderFactory) {
//        self.providerFactory = providerFactory
//    }
//    
//    public func makeSplashService() -> SplashService {
//        let provider = executor.makeProvider(for: SplashAPI.self)
//        return SplashService(provider: provider)
//    }
//
//    public func makeUserService() -> UserService {
//        let provider = providerFactory.makeProvider(for: UserAPI.self)
//        return UserService(provider: provider)
//    }
//
//    public func makePostService() -> PostService {
//        let provider = providerFactory.makeProvider(for: PostAPI.self)
//        return PostService(provider: provider)
//    }
}
