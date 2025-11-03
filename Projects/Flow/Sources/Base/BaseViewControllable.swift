//
//  BaseViewControllable.swift
//  Flow
//
//  Created by sanghyeon on 10/21/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


// BaseViewControllable.swift
import RIBs
import UIKit

public protocol BaseViewControllable: ViewControllable where Self: UIViewController {}

extension BaseViewControllable {
    public var uiviewController: UIViewController { self }
}
