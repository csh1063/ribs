//
//  MainRouter.swift
//  Flow
//
//  Created by sanghyeon on 10/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import RIBs

public protocol MainRouting: ViewableRouting {}

final class MainRouter: ViewableRouter<MainInteractor, MainViewController>, MainRouting {
    override init(interactor: MainInteractor, viewController: MainViewController) {
        super.init(interactor: interactor, viewController: viewController)
        interactor.router = self
    }
}
