//
//  LoginBuilder.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import UIKit

public protocol LoginBuildable: Buildable {
    func build(withListener listener: LoginListener) -> LoginRouting
}

final class LoginBuilder: Builder<LoginDependency>, LoginBuildable {
    func build(withListener listener: LoginListener) -> LoginRouting {
        let component = LoginComponent(dependency: dependency)
        let viewController = LoginViewController()
        let interactor = LoginInteractor(presenter: viewController, useCase: component.userUseCase)
        interactor.listener = listener
        return LoginRouter(interactor: interactor, viewController: viewController)
    }
}
