//
//  UserService.swift
//  Data
//
//  Created by sanghyeon on 11/18/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Moya
import RxSwift

public final class UserService {
    private let excuteor: DefaultNetworkExecutor
    
    public init(excuteor: DefaultNetworkExecutor) {
        self.excuteor = excuteor
    }
    
    func postLogin(id: String, pw: String) -> Single<AuthTokenDTO> {
        excuteor.request(UserAPI.login(id: id, pw: pw))
    }
    
    func getProfile() -> Single<UserDTO> {
        excuteor.request(UserAPI.profile)
    }
    
    
//    private let provider: BaseProvider<UserAPI>
//    
//    public init(provider: BaseProvider<UserAPI>) {
//        self.provider = provider
//    }
//    
//    func postLogin(id: String, pw: String) -> Single<AuthTokenDTO> {
//        provider.request(.login(id: id, pw: pw))
//    }
//    
//    func getProfile() -> Single<UserDTO> {
//        provider.request(.profile)
//    }
}
