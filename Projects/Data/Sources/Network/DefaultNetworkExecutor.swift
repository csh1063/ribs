//
//  NetworkExecutor.swift
//  Data
//
//  Created by sanghyeon on 12/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Moya
import RxSwift
import Domain

protocol NetworkExecutor {
    func request<T: TargetType, R: Decodable>(_ target: T) -> Single<R>
}

extension NetworkExecutor {
    func map(_ error: Error) -> NetworkError {
        if let decodingError = error as? DecodingError {
            return .decodingFailed(decodingError)
        } else if let network = error as? NetworkError {
            return network
        } else {
            return .networkFailed(error)
        }
    }
}

public final class DefaultNetworkExecutor: NetworkExecutor {
    private let providerFactory: ProviderFactory
    private let tokenRefresher: TokenRefresher
    
    public init(providerFactory: ProviderFactory, tokenRefresher: TokenRefresher) {
        self.providerFactory = providerFactory
        self.tokenRefresher = tokenRefresher
    }
    
    public func request<T: TargetType, R: Decodable>(_ target: T) -> Single<R> {
        let provider = providerFactory.makeProvider(for: T.self)
        
        var response: Single<R> = provider.request(target)
        
        if let baseApi = target as? BaseAPI, baseApi.requiresAuth {
            response = applyAuthRetry(to: response, target: target)
        }

        
//        if let baseApi = target as? BaseAPI, baseApi.requiresAuth {
//            response = response.retry(when: { [weak self] errorObservable in
//                errorObservable.flatMap { [weak self] error -> Completable in
//                    if let self = self, let moyaError = error as? MoyaError,
//                        moyaError.response?.statusCode == 401 {
//                        // 401 Unauthorized 발생 시 TokenRefresher 호출
//                        return self.tokenRefresher.refreshToken()
//                    }
//                    return .error(error)
//                }
//            })
//        }
        
        return response.catch { [weak self] error in
            .error(self?.map(error) ?? NetworkError.unkownedError)
        }
    }
}

private extension DefaultNetworkExecutor {

    func applyAuthRetry<R: Decodable>(
        to request: Single<R>,
        target: TargetType
    ) -> Single<R> {

        return request.retry(when: { [weak self] errors in
            errors.flatMap { error -> Completable in
                guard
                    let self = self,
                    let moyaError = error as? MoyaError,
                    moyaError.response?.statusCode == 401
                else {
                    return .error(error)
                }

                return self.tokenRefresher.refreshToken()
            }
        })
    }
}
