//
//  RootBuilder.swift
//  RIBs
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs

public protocol RootBuildable: Buildable {
    func build() -> LaunchRouting
}

public final class RootBuilder: Builder<RootDependency>, RootBuildable {

    override public init(dependency: RootDependency) {
        super.init(dependency: dependency)
    }

    public func build() -> LaunchRouting {
        let component = RootComponent(dependency: dependency)
        let viewController = RootViewController()
        let interactor = RootInteractor(presenter: viewController)

        let splashBuilder = SplashBuilder(dependency: component)
        let loginBuilder = LoginBuilder(dependency: component)
        let mainBuilder = MainBuilder(dependency: component)

        return RootRouter(
            interactor: interactor,
            viewController: viewController,
            splashBuilder: splashBuilder,
            loginBuilder: loginBuilder,
            mainBuilder: mainBuilder
        )
    }
}
