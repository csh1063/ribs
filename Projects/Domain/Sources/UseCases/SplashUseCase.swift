//
//  SplashUseCase.swift
//  Domain
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RxSwift

public protocol SplashUseCase {
    func initSplash() -> Single<String>
    func authCheck() -> Single<Bool>
}

public final class DefaultSplashUseCase: SplashUseCase {
    private let repository: SplashRepository
    
    public init(repository: SplashRepository) {
        self.repository = repository
    }
    
    public func initSplash() -> Single<String> {
        repository.initSplash()
    }
    
    public func authCheck() -> Single<Bool> {
        print("DefaultSplashUseCase authCheck")
        return repository.authCheck()
    }
}
