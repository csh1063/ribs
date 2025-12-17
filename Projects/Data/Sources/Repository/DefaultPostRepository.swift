//
//  DefaultPostRepository.swift
//  Data
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import Domain
import RxSwift

public final class DefaultPostRepository: PostRepository {
    private let service: PostService
    
    public init(service: PostService) {
        self.service = service
    }
    
    public func fetchItems(query: String, page: Int) -> Single<PostList> {
        service.fetchItems(query: query, page: page)
            .map { $0.toData() }
    }
}
