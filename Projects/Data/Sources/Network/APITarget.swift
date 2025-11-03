//
//  APITarget.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Moya

public enum APITarget {
    case login(email: String, password: String)
    case fetchItems(query: String?)
}

extension APITarget: TargetType {
    public var baseURL: URL { URL(string: "https://dummyapi.example.com")! }

    public var path: String {
        switch self {
        case .login:
            return "/login"
        case .fetchItems:
            return "/items"
        }
    }

    public var method: Moya.Method {
        switch self {
        case .login:
            return .post
        case .fetchItems:
            return .get
        }
    }

    public var task: Task {
        switch self {
        case let .login(email, password):
            let params = ["email": email, "password": password]
            return .requestParameters(parameters: params, encoding: JSONEncoding.default)
        case let .fetchItems(query):
            let params = ["q": query ?? ""]
            return .requestParameters(parameters: params, encoding: URLEncoding.queryString)
        }
    }

    public var headers: [String : String]? {
        ["Content-Type": "application/json"]
    }

    public var sampleData: Data {
        switch self {
        case .login:
            return """
            {"id": "1", "name": "Sanghyeon", "token": "abcd1234"}
            """.data(using: .utf8)!
        case .fetchItems:
            return """
            [
              {"id": 1, "title": "Item 1", "description": "First item"},
              {"id": 2, "title": "Item 2", "description": "Second item"}
            ]
            """.data(using: .utf8)!
        }
    }
}
