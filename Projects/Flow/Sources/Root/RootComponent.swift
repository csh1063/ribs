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
    var userRepository: UserRepository { get }
    var itemRepository: ItemRepository { get }
}

final class RootComponent: Component<RootDependency>, RootDependency {
    // expose repositories to children via this component
    var userRepository: UserRepository { dependency.userRepository }
    var itemRepository: ItemRepository { dependency.itemRepository }

    // build UseCases centrally so children don't have to create them
    lazy var loginUseCase: UserUseCase = DefaultUserUseCase(repository: userRepository)
    lazy var fetchItemsUseCase: ItemsUseCase = DefaultItemsUseCase(repository: itemRepository)
}

// MARK: - 하위 RIB 의존성 제공
extension RootComponent: SplashDependency {
    var authUserUseCase: UserUseCase {
        loginUseCase
    }
}

extension RootComponent: LoginDependency {
    var loginUseCaseProvider: UserUseCase {
        loginUseCase
    }
}

extension RootComponent: MainDependency {
    var userUserCase: UserUseCase {
        loginUseCase
    }
    
    var fetchItemsUseCaseProvider: ItemsUseCase {
        fetchItemsUseCase
    }
}
