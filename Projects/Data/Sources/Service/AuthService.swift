//
//  AuthService.swift
//  Data
//
//  Created by sanghyeon on 12/11/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Moya
import RxSwift

public final class AuthService {
    let executor: PlainNetworkExecutor

    public init(executor: PlainNetworkExecutor) {
        self.executor = executor
    }

    func refresh(_ token: String) -> Single<AuthTokenDTO> {
        executor.request(AuthAPI.refresh(token))
    }
    
//    let provider: BaseProvider<AuthAPI>
//
//    init(provider: BaseProvider<AuthAPI>) {
//        self.provider = provider
//    }
//
//    func refresh(_ token: String) -> Single<AuthTokenDTO> {
//        provider.request(.refresh(token))
//    }
}
