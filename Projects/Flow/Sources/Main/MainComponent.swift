//
//  MainComponent.swift
//  Flow
//
//  Created by sanghyeon on 10/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import RIBs
import Domain

protocol MainDependency: Dependency {
    var userUserCase: UserUseCase { get }
    var fetchItemsUseCase: ItemsUseCase { get }
}

final class MainComponent: Component<MainDependency>, MainDependency {
    var userUserCase: UserUseCase { dependency.userUserCase }
    var fetchItemsUseCase: ItemsUseCase { dependency.fetchItemsUseCase }
}
