//
//  AuthAPI.swift
//  Data
//
//  Created by sanghyeon on 12/11/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Moya
import Foundation

enum AuthAPI: BaseAPI {
    case refresh(String)
    
    var path: String {
        return "/refreshToken"
    }
    
    var method: Moya.Method {
        return .post
    }
    
    var parameter: [String: Any] {
        switch self {
        case .refresh(let token):
            return ["refreshToken": token]
        }
    }
}
