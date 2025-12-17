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
    func display(items: [Post])
}

final class MainInteractor: PresentableInteractor<MainPresentable>, MainInteractable {
    weak var router: MainRouting?
    weak var listener: MainListener?

    private let userUseCase: UserUseCase
    private let useCase: PostUseCase
    private let disposeBag = DisposeBag()
    
    private var currPage: Int = 0

    // search subject to accept search text from view
    private let searchSubject = BehaviorSubject<String?>(value: nil)

    init(presenter: MainPresentable, userUseCase: UserUseCase, useCase: PostUseCase) {
        self.userUseCase = userUseCase
        self.useCase = useCase
        super.init(presenter: presenter)
        presenter.listener = self

        // bind searchSubject -> api calls -> present items
        searchSubject
            .debounce(.milliseconds(300), scheduler: MainScheduler.instance)
            .distinctUntilChanged { ($0 ?? "") == ($1 ?? "") }
            .flatMapLatest { [weak self] q -> Observable<PostList> in
                guard let self = self else {
                    return .just(PostList(list: [], hasNext: false))
                }
                return self.useCase.execute(query: q ?? "", page: currPage)
                    .catchAndReturn(PostList(list: [], hasNext: false))
                    .asObservable()
                    // on error, return empty
            }
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] postList in
                self?.presenter.display(items: postList.list)
            })
            .disposed(by: disposeBag)
    }

    // when view notifies search changes
    func setSearchText(_ text: String?) {
        searchSubject.onNext(text)
    }
    
    func logout() {
        self.userUseCase.resetSession()
            .subscribe(
                onCompleted: { [weak self] in
                    self?.listener?.mainDidRequestLogout()
                },
                onError: { error in
                    print("에러 발생: \(error)")
                }
            )
            .disposed(by: disposeBag)
    }
}

extension MainInteractor: MainPresentableListener {
    func logoutButtonTapped() {
        self.logout()
    }
    
    func searchTextChanged(_ text: String?) {
        setSearchText(text)
    }

    func didSelectItem(_ item: Post) {
        // maybe present detail - not implemented here
    }
}
