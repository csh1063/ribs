//
//  RootViewController.swift
//  RIBs
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import RIBs

public protocol RootPresentable: Presentable {}

protocol RootViewControllable: ViewControllable {}

public final class RootViewController: UIViewController,
                                       RootPresentable,
                                       RootViewControllable,
                                       BaseViewControllable {
    
//    private var current: UIViewController?

    public override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
    }
    
    func replaceChild(_ child: UIViewController) {

        let old = current
        self.current = child
        
        addChild(child)
        if let old = old {
            old.willMove(toParent: nil)
            old.view.removeFromSuperview()
            old.removeFromParent()
        }
        view.addSubview(child.view)
        child.didMove(toParent: self)
    }
    
    func presentChild(_ child: UIViewController?) {
        
        let old = current
        self.current = child
        
//        addChild(child)
        if let old = old {
            old.willMove(toParent: nil)
            old.view.removeFromSuperview()
            old.removeFromParent()
        }

        guard !animationInProgress else {
            return
        }

        if presentedViewController != nil {
            animationInProgress = true
            dismiss(animated: true) { [weak self] in
                if self?.current != nil {
                    self?.presentTargetViewController()
                } else {
                    self?.animationInProgress = false
                }
            }
        } else {
            presentTargetViewController()
        }
    }

    // MARK: - Private
    // 이동 할 화면 콘트롤러.
    private var current: UIViewController?
    // 애니메이션 체크 변수.
    private var animationInProgress = false
    // 이동 할 화면은 모두 팝업 형택로 띄우게 작성 되어 있다.
    // 만약 전체 화면 속성으로 띄우고 싶은 경우 어디에서 설정 해 주어야 하는가?
    private func presentTargetViewController() {
        if let targetViewController = current {
            animationInProgress = true
            let vc = targetViewController
            vc.modalPresentationStyle = .fullScreen
            present(vc, animated: true) { [weak self] in
                self?.animationInProgress = false
            }
        }
    }
}
