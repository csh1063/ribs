//
//  RootInteractor.swift
//  RIBs
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs

public protocol RootInteractable: Interactable {
    var router: RootRouting? { get set }
}

public final class RootInteractor: PresentableInteractor<RootPresentable>, RootInteractable {

    public weak var router: RootRouting?

    public override func didBecomeActive() {
        super.didBecomeActive()
//        router?.routeToSplash()
    }
}

// MARK: - Child Listeners
extension RootInteractor: SplashListener {
    public func splashDidFinish(isLogined: Bool) {
        if isLogined {
            router?.routeToMain()
        } else {
            router?.routeToLogin()
        }
    }
}

extension RootInteractor: LoginListener {
    public func loginDidSucceed() {
        router?.routeToMain()
    }
    
    public func loginDidFail() {
        // 로그인 실패 처리
    }
}

extension RootInteractor: MainListener {
    public func mainDidRequestLogout() {
        router?.routeToLogout()
    }
}
