//
//  RootRouter.swift
//  RIBs
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import UIKit

public protocol RootRouting: LaunchRouting {
    func routeToSplash()
    func routeToLogin()
    func routeToMain()
    func routeToLogout()
}

public final class RootRouter: LaunchRouter<RootInteractor, RootViewController>, RootRouting {

    private let splashBuilder: SplashBuildable
    private let loginBuilder: LoginBuildable
    private let mainBuilder: MainBuildable

    private var current: ViewableRouting?

    public init(
        interactor: RootInteractor,
        viewController: RootViewController,
        splashBuilder: SplashBuildable,
        loginBuilder: LoginBuildable,
        mainBuilder: MainBuildable
    ) {
        self.splashBuilder = splashBuilder
        self.loginBuilder = loginBuilder
        self.mainBuilder = mainBuilder
        super.init(interactor: interactor, viewController: viewController)
        interactor.router = self
    }
    
    public override func didLoad() {
        super.didLoad()
        self.routeToSplash()
    }

    public func routeToSplash() {
        
        let splash = splashBuilder.build(withListener: interactor)
        self.attachChild(splash)
        self.viewController.replaceChild(splash.viewControllable.uiviewController)
        self.current = splash
    }

    public func routeToLogin() {
        
        self.detachCurrent()
        
        let login = loginBuilder.build(withListener: interactor)
        self.attachChild(login)
        self.viewController.presentChild(login.viewControllable.uiviewController)
        self.current = login
    }

    public func routeToMain() {
        
        self.detachCurrent()
        
        let main = mainBuilder.build(withListener: interactor)
        self.attachChild(main)
        self.viewController.presentChild(main.viewControllable.uiviewController)
        self.current = main
    }
    
    public func routeToLogout() {
        self.detachCurrent()
        
        self.viewController.dismiss(animated: true) {
            self.detachCurrent()
            self.routeToSplash()
        }
    }

    private func detachCurrent() {
        
        if let current = current {
            detachChild(current)
            
            self.current = nil
        }
    }
}
