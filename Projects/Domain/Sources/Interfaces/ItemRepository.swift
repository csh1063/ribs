//
//  ItemRepository.swift
//  Domain
//
//  Created by sanghyeon on 10/15/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import RxSwift

public protocol ItemRepository {
    func fetchItems(query: String?) -> Observable<[Item]>
}
