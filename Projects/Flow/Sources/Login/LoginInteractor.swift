//
//  LoginInteractor.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RIBs
import Domain
import RxSwift

protocol LoginInteractable: Interactable {
    var router: LoginRouting? { get set }
    var listener: LoginListener? { get set }
}

public protocol LoginListener: AnyObject {
    func loginDidSucceed()
    func loginDidFail()
}

protocol LoginPresentable: Presentable {
    var listener: LoginPresentableListener? { get set }
    func showLoginError(_ message: String?)
}

final class LoginInteractor: PresentableInteractor<LoginPresentable>, LoginInteractable {
    weak var router: LoginRouting?
    weak var listener: LoginListener?

    private let loginUseCase: UserUseCase
    private let disposeBag = DisposeBag()

    init(presenter: LoginPresentable, loginUseCase: UserUseCase) {
        self.loginUseCase = loginUseCase
        super.init(presenter: presenter)
        presenter.listener = self
    }

    func performLogin(email: String, password: String) {
        // simple validation
        guard !email.isEmpty, !password.isEmpty else {
            presenter.showLoginError("이메일과 비밀번호를 입력해주세요.")
            return
        }
        presenter.showLoginError(nil) // clear

        loginUseCase.execute(email: email, password: password)
            .observe(on: MainScheduler.instance)
            .subscribe(onSuccess: { [weak self] success in
                if success {
                    self?.listener?.loginDidSucceed()
                } else {
                    self?.presenter.showLoginError("로그인에 실패했습니다. 이메일/비밀번호를 확인하세요.")
                    self?.listener?.loginDidFail()
                }
            }, onFailure: { [weak self] error in
                self?.presenter.showLoginError("네트워크 오류가 발생했습니다.")
                self?.listener?.loginDidFail()
            })
            .disposed(by: disposeBag)
    }
}

extension LoginInteractor: LoginPresentableListener {
    func didTapLogin(email: String, password: String) {
        performLogin(email: email, password: password)
    }
}
