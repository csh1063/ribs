//
//  NetworkError.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public enum NetworkError: Error {
    case decodingError
    case serverError(String)
    case unknown
}
