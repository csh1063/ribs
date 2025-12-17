//
//  ItemService.swift
//  Data
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Moya
import RxSwift

public final class PostService {
    private let excuteor: DefaultNetworkExecutor
    
    public init(excuteor: DefaultNetworkExecutor) {
        self.excuteor = excuteor
    }
    
    func fetchItems(query: String, page: Int) -> Single<PostResponse> {
        excuteor.request(PostAPI.posts(query: query, page: page))
    }
    
//    private let provider: BaseProvider<PostAPI>
//    
//    public init(provider: BaseProvider<PostAPI>) {
//        self.provider = provider
//    }
//    
//    func fetchItems(query: String, page: Int) -> Single<PostResponse> {
//        provider.request(.posts(query: query, page: page))
//    }
}

