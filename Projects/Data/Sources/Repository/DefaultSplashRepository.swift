//
//  DefaultSplashRepository.swift
//  Data
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Domain
import RxSwift

public final class DefaultSplashRepository: SplashRepository {
    private let service: SplashService
    
    public init(service: SplashService) {
        self.service = service
    }
    
    public func initSplash() -> Single<String> {
        service.initSplash()
            .map { $0.imageUrl }
    }
    
    public func authCheck() -> Single<Bool> {
        print("DefaultSplashRepository authCheck")
        return service.authCheck()
            .map { $0.isAuthed }
    }
}
