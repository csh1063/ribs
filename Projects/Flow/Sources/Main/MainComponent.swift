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
    var userUseCase: UserUseCase { get }
    var postUseCase: PostUseCase { get }
}

final class MainComponent: Component<MainDependency>, MainDependency {
    var userUseCase: UserUseCase { dependency.userUseCase }
    var postUseCase: PostUseCase { dependency.postUseCase }
}
