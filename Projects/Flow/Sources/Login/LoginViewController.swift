//
//  LoginViewController.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import RIBs

protocol LoginPresentableListener: AnyObject {
    func didTapLogin(email: String, password: String)
}

protocol LoginViewControllable: ViewControllable {}

final class LoginViewController: UIViewController,
                                 LoginPresentable,
                                 LoginViewControllable,
                                 BaseViewControllable {
    
    weak var listener: LoginPresentableListener?

    private let emailField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "email@example.com"
        tf.borderStyle = .roundedRect
        tf.autocapitalizationType = .none
        return tf
    }()
    private let passwordField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "password"
        tf.borderStyle = .roundedRect
        tf.isSecureTextEntry = true
        return tf
    }()
    private let loginButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("로그인", for: .normal)
        return b
    }()
    private let errorLabel: UILabel = {
        let l = UILabel()
        l.textColor = .systemRed
        l.font = UIFont.systemFont(ofSize: 13)
        l.numberOfLines = 0
        l.textAlignment = .left
        l.isHidden = true
        return l
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        let stack = UIStackView(arrangedSubviews: [emailField, passwordField, loginButton, errorLabel])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
    }

    @objc private func loginTapped() {
        listener?.didTapLogin(email: emailField.text ?? "", password: passwordField.text ?? "")
    }

    func showLoginError(_ message: String?) {
        if let msg = message, !msg.isEmpty {
            errorLabel.text = msg
            errorLabel.isHidden = false
        } else {
            errorLabel.text = nil
            errorLabel.isHidden = true
        }
    }
}
