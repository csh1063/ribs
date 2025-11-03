//
//  MainInteractor.swift
//  Flow
//
//  Created by sanghyeon on 10/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import RIBs
import Domain
import RxSwift

protocol MainInteractable: Interactable {
    var router: MainRouting? { get set }
    var listener: MainListener? { get set }
}

public protocol MainListener: AnyObject {
    func mainDidRequestLogout()
}

protocol MainPresentable: Presentable {
    var listener: MainPresentableListener? { get set }
    func display(items: [Item])
}

final class MainInteractor: PresentableInteractor<MainPresentable>, MainInteractable {
    weak var router: MainRouting?
    weak var listener: MainListener?

    private let userUseCase: UserUseCase
    private let fetchItemsUseCase: ItemsUseCase
    private let disposeBag = DisposeBag()

    // search subject to accept search text from view
    private let searchSubject = BehaviorSubject<String?>(value: nil)

    init(presenter: MainPresentable, userUseCase: UserUseCase, fetchItemsUseCase: ItemsUseCase) {
        self.userUseCase = userUseCase
        self.fetchItemsUseCase = fetchItemsUseCase
        super.init(presenter: presenter)
        presenter.listener = self

        // bind searchSubject -> api calls -> present items
        searchSubject
            .debounce(.milliseconds(300), scheduler: MainScheduler.instance)
            .distinctUntilChanged { ($0 ?? "") == ($1 ?? "") }
            .flatMapLatest { [weak self] q -> Observable<[Item]> in
                guard let self = self else { return .just([]) }
                return self.fetchItemsUseCase.execute(query: q)
                    .catchAndReturn([Item(id: 0, title: "0", description: "0"),
                                     Item(id: 1, title: "1", description: "1")]) // on error, return empty
            }
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] items in
                self?.presenter.display(items: items)
            })
            .disposed(by: disposeBag)
    }

    // when view notifies search changes
    func setSearchText(_ text: String?) {
        searchSubject.onNext(text)
    }
    
    func logout() {
        self.userUseCase.clearUserInfo()
        self.listener?.mainDidRequestLogout()
    }
}

extension MainInteractor: MainPresentableListener {
    func logoutButtonTapped() {
        self.logout()
    }
    
    func searchTextChanged(_ text: String?) {
        setSearchText(text)
    }

    func didSelectItem(_ item: Item) {
        // maybe present detail - not implemented here
    }
}
