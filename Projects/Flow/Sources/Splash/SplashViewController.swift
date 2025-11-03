//
//  SplashViewController.swift
//  Flow
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import RIBs

protocol SplashPresentableListener: AnyObject {
    // view→interactor events (none for simple splash)
}

protocol SplashViewControllable: ViewControllable {}

final class SplashViewController: UIViewController,
                                  SplashPresentable,
                                  SplashViewControllable,
                                  BaseViewControllable {
    weak var listener: SplashPresentableListener?

    private let stack = UIStackView()
    private var labels: [UILabel] = []
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        
        
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        // placeholder labels
        for i in 0..<3 {
            let l = UILabel(frame: CGRect(origin: CGPoint.zero, size: CGSize.init(width: 100, height: 50)))
            l.font = UIFont.systemFont(ofSize: 18, weight: .medium)
            l.textColor = .black
            l.text = "text\(i)"
            
            stack.addArrangedSubview(l)
            labels.append(l)
        }
        self.view.layoutIfNeeded()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        
    }

    func showSplashTexts(_ texts: [String]) {
        // set texts to labels (if fewer than 3, fill blanks)
        for i in 0..<3 {
            let text = i < texts.count ? texts[i] : ""
            labels[i].text = text
            // animate in
            UIView.animate(withDuration: 1, delay: Double(i) * 1, options: [], animations: {
                self.labels[i].alpha = 1
            }, completion: nil)
        }
    }
}
