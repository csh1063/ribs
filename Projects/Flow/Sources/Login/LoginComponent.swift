//
//  LoginComponent.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import Domain

protocol LoginDependency: Dependency {
    var userUseCase: UserUseCase { get } // provided by RootComponent
}

final class LoginComponent: Component<LoginDependency>, LoginDependency {
    var userUseCase: UserUseCase { dependency.userUseCase }
}
