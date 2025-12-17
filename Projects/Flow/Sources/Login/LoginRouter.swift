//
//  LoginRouter.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs

public protocol LoginRouting: ViewableRouting {}

final class LoginRouter: ViewableRouter<LoginInteractor, LoginViewController>, LoginRouting {
    override init(interactor: LoginInteractor, viewController: LoginViewController) {
        super.init(interactor: interactor, viewController: viewController)
        interactor.router = self
    }
}
