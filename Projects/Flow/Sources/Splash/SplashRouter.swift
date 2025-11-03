//
//  SplashRouter.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import UIKit

final class SplashRouter: ViewableRouter<SplashInteractor, SplashViewController>, SplashRouting {
    override init(interactor: SplashInteractor, viewController: SplashViewController) {
        super.init(interactor: interactor, viewController: viewController)
        interactor.router = self
    }
}
