//
//  SplashInteractor.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import RxSwift
import Domain

protocol SplashBuildable: Buildable {
    func build(withListener listener: SplashListener) -> SplashRouting
}

protocol SplashRouting: ViewableRouting {}

protocol SplashInteractable: Interactable {
    var router: SplashRouting? { get set }
    var listener: SplashListener? { get set }
}

public protocol SplashListener: AnyObject {
    func splashDidFinish(isLogined: Bool)
}

protocol SplashPresentable: Presentable {
    var listener: SplashPresentableListener? { get set }
    func showSplashTexts(_ texts: [String])
}

final class SplashInteractor: PresentableInteractor<SplashPresentable>, SplashInteractable {
    weak var router: SplashRouting?
    weak var listener: SplashListener?

    private let authUserUseCase: UserUseCase
    private let disposeBag = DisposeBag()

    init(presenter: SplashPresentable, authUserUseCase: UserUseCase) {
        self.authUserUseCase = authUserUseCase
        super.init(presenter: presenter)
        presenter.listener = self
    }

    override func didBecomeActive() {
        super.didBecomeActive()
        Observable<Int>.timer(.seconds(2), scheduler: MainScheduler.instance)
            .subscribe(onNext: { [weak self] _ in
                guard let self = self else {return}
                self.presenter.showSplashTexts(["go0", "go1", "go2"])
                Observable<Int>.timer(.seconds(1), scheduler: MainScheduler.instance)
                    .subscribe(onNext: { [weak self] _ in
                        guard let self = self else {return}
                        self.authUserUseCase.checkLogined()
                            .subscribe(onSuccess: { isLogined in
                                
                                self.listener?.splashDidFinish(isLogined: isLogined)
    //                            self?.listener?.splashDidFinish(isLogined: Bool.random())
                                
                            })
                            .disposed(by: self.disposeBag)
                    })
                    .disposed(by: self.disposeBag)
            })
            .disposed(by: self.disposeBag)
        // call items API -> take first 3 item titles as splash texts, show them
//        fetchItemsUseCase.execute(query: nil)
//            .take(1) // just one emission
//            .observe(on: MainScheduler.instance)
//            .subscribe(onNext: { [weak self] items in
//                let texts = items.prefix(3).map { $0.title }
//                self?.presenter.showSplashTexts(texts)
//                // show for 2 seconds then notify parent
//                Observable<Int>.timer(.seconds(2), scheduler: MainScheduler.instance)
//                    .subscribe(onNext: { [weak self] _ in
//                        self?.listener?.splashDidFinish()
//                    })
//                    .disposed(by: self!.disposeBag)
//            }, onError: { [weak self] _ in
//                // fallback: still navigate after short delay
//                Observable<Int>.timer(.seconds(2), scheduler: MainScheduler.instance)
//                    .subscribe(onNext: { [weak self] _ in
//                        self?.listener?.splashDidFinish()
//                    })
//                    .disposed(by: self!.disposeBag)
//            })
//            .disposed(by: disposeBag)
    }
}

extension SplashInteractor: SplashPresentableListener {
    // no view events for now
}


//final class SplashInteractor: PresentableInteractor<SplashViewController> {
//    weak var listener: SplashListener?
//    private let disposeBag = DisposeBag()
//
//    override func didBecomeActive() {
//        super.didBecomeActive()
//        startSplashTimer()
//    }
//
//    private func startSplashTimer() {
//        // 2초 후 완료 이벤트 전달
//        Observable<Int>.timer(.seconds(2), scheduler: MainScheduler.instance)
//            .subscribe(onNext: { [weak self] _ in
//                self?.listener?.splashDidFinish()
//            })
//            .disposed(by: disposeBag)
//    }
//}
