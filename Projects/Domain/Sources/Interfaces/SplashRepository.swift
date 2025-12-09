//
//  SplashRepository.swift
//  Domain
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RxSwift

public protocol SplashRepository {
    func initSplash() -> Single<String>
    func authCheck() -> Single<Bool>
}
