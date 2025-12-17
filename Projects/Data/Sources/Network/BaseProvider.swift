//
//  BaseProvider.swift
//  RecipeManager
//
//  Created by sanghyeon on 9/5/25.
//

import Moya
import Foundation
import Domain
import RxSwift

public final class BaseProvider<U: TargetType>: MoyaProvider<U> {
    
    public init(
        endpointClosure: @escaping EndpointClosure = MoyaProvider.defaultEndpointMapping,
        stubClosure: @escaping StubClosure = MoyaProvider.neverStub,
        plugins: [PluginType] = []
    ) {
        let session = Moya.Session()
        var newPlugins = plugins
        newPlugins.append(MoyaLoggingPlugin())
        super.init(session: session, plugins: newPlugins)
    }

    func rxRequest(_ target: U) -> Single<Response> {
        return Single.create { single in
            self.request(target) { result in
                switch result {
                case .success(let response):
                    single(.success(response))
                case .failure(let error):
                    single(.failure(error))
                }
            }
            
            return Disposables.create()
        }
    }
    
    func request<T: Decodable>(_ target: U) -> Single<T> {
        return rxRequest(target)
            .map { response in
                let decoded = try JSONDecoder().decode(BaseDTO<T>.self, from: response.data)
                
                guard let data = decoded.data else {
                    throw NetworkError.invalidResponse
                }
                
                return data
            }
//            .catch { error in
//                let networkError: NetworkError
//                
//                if let decodingError = error as? DecodingError {
//                    networkError = .decodingFailed(decodingError)
//                } else if let network = error as? NetworkError {
//                    networkError = network
//                } else {
//                    networkError = .networkFailed(error)
//                }
//                
//                return .error(networkError)
//            }
    }
}
