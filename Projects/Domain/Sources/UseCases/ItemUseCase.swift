//
//  ItemsUseCase.swift
//  Domain
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift

public protocol ItemsUseCase {
    func execute(query: String?) -> Observable<[Item]>
}

public final class DefaultItemsUseCase: ItemsUseCase {
    private let repository: ItemRepository

    public init(repository: ItemRepository) {
        self.repository = repository
    }

    public func execute(query: String?) -> Observable<[Item]> {
        return repository.fetchItems(query: query)
    }
}
