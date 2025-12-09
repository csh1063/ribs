//
//  AppComponent.swift
//  App
//
//  Created by sanghyeon on 10/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import RIBs
import Domain
import Data
import Flow

final class AppComponent: RootDependency {
    
    var userRepository: UserRepository
    var itemRepository: ItemRepository
    
    var service = APIService(stub: false)
    // 앱 전역에서 필요한 의존성을 제공할 수 있음
    // 예: API Client, App Config, Analytics
    
    // 초기화 시점에서 실제 구현체 생성
    init() {
        self.userRepository = DefaultUserRepository(apiService: service)
        self.itemRepository = DefaultItemRepository(apiService: service)
    }
}
