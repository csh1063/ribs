//
//  SplashBuilder.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import UIKit

final class SplashBuilder: Builder<SplashDependency>, SplashBuildable {
    func build(withListener listener: SplashListener) -> SplashRouting {
        let component = SplashComponent(dependency: dependency)
        let viewController = SplashViewController()
        let interactor = SplashInteractor(presenter: viewController, authUserUseCase: component.authUserUseCase)
        interactor.listener = listener
        return SplashRouter(interactor: interactor, viewController: viewController)
    }
}
