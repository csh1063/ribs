//
//  RootComponent.swift
//  RIBs
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import Domain

public protocol RootDependency: Dependency {
    var splashRepository: SplashRepository { get }
    var userRepository: UserRepository { get }
    var postRepository: PostRepository { get }
}

final class RootComponent: Component<RootDependency>, RootDependency {
    // expose repositories to children via this component
    var splashRepository: SplashRepository { dependency.splashRepository }
    var userRepository: UserRepository { dependency.userRepository }
    var postRepository: PostRepository { dependency.postRepository }

    // build UseCases centrally so children don't have to create them
    lazy var splashUseCase: SplashUseCase = DefaultSplashUseCase(repository: splashRepository)
    lazy var userUseCase: UserUseCase = DefaultUserUseCase(repository: userRepository)
    lazy var postUseCase: PostUseCase = DefaultPostUseCase(repository: postRepository)
}

// MARK: - 하위 RIB 의존성 제공
extension RootComponent: SplashDependency {
    // 동일 이름
}

extension RootComponent: LoginDependency {
    // 동일 이름
}

extension RootComponent: MainDependency {
    // 동일 이름
}
