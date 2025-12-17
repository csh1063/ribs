//
//  SplashComponent.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import Domain

protocol SplashDependency: Dependency {
    var splashUseCase: SplashUseCase { get }
}

final class SplashComponent: Component<SplashDependency>, SplashDependency {
    var splashUseCase: SplashUseCase { dependency.splashUseCase }
}
