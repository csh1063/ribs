//
//  DefaultItemRepository.swift
//  Data
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import RxSwift
import Domain

public final class DefaultItemRepository: ItemRepository {
    private let apiService: APIServiceProtocol

    public init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }

//    public func fetchItems(query: String?) -> Single<[Item]> {
//        return apiService
//            .request(.fetchItems(query: query), type: [ItemDTO].self)
//            .map { $0.map { $0.toDomain() } }
//    }
    
    public func fetchItems(query: String?) -> Observable<[Item]> {
        return Observable.create { [weak self] observer in
            guard let self = self else {
                observer.onCompleted()
                return Disposables.create()
            }

            let single = self.apiService
                .request(.fetchItems(query: query), type: [ItemDTO].self)

            let disposable = single
                .subscribe(
                    onSuccess: { items in
                        observer.onNext(items.map { $0.toDomain() })
                        observer.onCompleted()
                    },
                    onFailure: { error in
                        observer.onError(error)
                    }
                )

            return Disposables.create {
                disposable.dispose()
            }
        }
    }

}
