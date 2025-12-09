//
//  PostUseCase.swift
//  Domain
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import RxSwift

public protocol PostUseCase {
    func execute(query: String, page: Int) -> Single<PostList>
}

public final class DefaultPostUseCase: PostUseCase {
    private let repository: PostRepository
    
    public init(repository: PostRepository) {
        self.repository = repository
    }
    
    public func execute(query: String, page: Int) -> Single<PostList> {
        repository.fetchItems(query: query, page: page)
    }
}
Refactoring
