//
//  MainBuilder.swift
//  Flow
//
//  Created by sanghyeon on 10/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import RIBs
import UIKit

protocol MainBuildable: Buildable {
    func build(withListener listener: MainListener) -> MainRouting
}

final class MainBuilder: Builder<MainDependency>, MainBuildable {
    func build(withListener listener: MainListener) -> MainRouting {
        let component = MainComponent(dependency: dependency)
        let viewController = MainViewController()
        let interactor = MainInteractor(presenter: viewController,
                                        userUseCase: component.userUserCase,
                                        fetchItemsUseCase: component.fetchItemsUseCase)
        interactor.listener = listener
        return MainRouter(interactor: interactor, viewController: viewController)
    }
}
