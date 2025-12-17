//
//  PlainNetworkExecutor.swift
//  Data
//
//  Created by sanghyeon on 12/16/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift
import Moya
import Domain

public final class PlainNetworkExecutor {
    
    private let providerFactory: ProviderFactory
    
    public init(providerFactory: ProviderFactory) {
        self.providerFactory = providerFactory
    }
    
    public func request<T: TargetType, R: Decodable>(_ target: T) -> Single<R> {
        let provider = providerFactory.makeProvider(for: T.self)
        
        var response: Single<R> = provider.request(target)
        
        return response.catch { error in
            let networkError: NetworkError
            
            if let decodingError = error as? DecodingError {
                networkError = .decodingFailed(decodingError)
            } else if let network = error as? NetworkError {
                networkError = network
            } else {
                networkError = .networkFailed(error)
            }
            
            return .error(networkError)
        }
    }
}
