//
//  APIServiceProtocol.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift
import Moya

public protocol APIServiceProtocol {
    func request<T: Decodable>(_ target: APITarget, type: T.Type) -> Single<T>
}

public final class APIService: APIServiceProtocol {
    private let provider: MoyaProvider<APITarget>

    public init(stub: Bool = false) {
        if stub {
            self.provider = MoyaProvider<APITarget>(stubClosure: MoyaProvider.immediatelyStub)
        } else {
            self.provider = MoyaProvider<APITarget>()
        }
    }

    public func request<T: Decodable>(_ target: APITarget, type: T.Type) -> Single<T> {
        return Single.create { [weak self] single in
            guard let self = self else { return Disposables.create() }

            let cancellable = self.provider.request(target) { result in
                switch result {
                case .success(let response):
                    do {
                        let decoded = try JSONDecoder().decode(T.self, from: response.data)
                        single(.success(decoded))
                    } catch {
                        single(.failure(NetworkError.decodingError))
                    }
                case .failure(let error):
                    single(.failure(error))
                }
            }

            return Disposables.create { cancellable.cancel() }
        }
    }
}
