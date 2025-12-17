//
//  SplashService.swift
//  Data
//
//  Created by sanghyeon on 11/18/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Moya
import RxSwift

public final class SplashService {
    
    private let excuteor: DefaultNetworkExecutor
    public init(excuteor: DefaultNetworkExecutor) {
        self.excuteor = excuteor
    }
    
    func initSplash() -> Single<SplashResponse> {
        excuteor.request(SplashAPI.splashImage)
    }
    
    func authCheck() -> Single<AuthCheckResponse> {
        excuteor.request(SplashAPI.authCheck)
    }
//    private let provider: BaseProvider<SplashAPI>
//    
//    public init(provider: BaseProvider<SplashAPI>) {
//        self.provider = provider
//    }
//
//    func initSplash() -> Single<SplashResponse> {
//        provider.request(.splashImage)
//    }
//    
//    func authCheck() -> Single<AuthCheckResponse> {
//        provider.request(.authCheck)
//    }
}
