//
//  MainViewController.swift
//  Flow
//
//  Created by sanghyeon on 10/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import UIKit
import RIBs
import Domain

//protocol MainPresentableListener: AnyObject {
//    func searchTextChanged(_ text: String?)
//    func didSelectItem(_ item: Item)
//}
//
//protocol MainViewControllable: ViewControllable {}
//
//final class MainViewController: UIViewController,
//                                MainPresentable,
//                                MainViewControllable,
//                                BaseViewControllable {
//    
//    weak var listener: MainPresentableListener?
//
//    private let tableView = UITableView()
//    private let searchBar = UISearchBar()
//    private var items: [Item] = []
//    private let disposeBag = DisposeBag()
//    
//    // RxRelay로 delegate proxy 안전하게 처리
////    private let searchTextRelay = BehaviorRelay<String?>(value: nil)
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = .white
//        setupUI()
//        bindUI()
//        // initial load
//        listener?.searchTextChanged(nil)
//    }
//
//    private func setupUI() {
//        navigationItem.titleView = searchBar
//        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
//        tableView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(tableView)
//        NSLayoutConstraint.activate([
//            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            tableView.topAnchor.constraint(equalTo: view.topAnchor),
//            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
//        ])
//    }
//
//    private func bindUI() {
//        // RxRelay로 searchBar delegate 문제 방지
//        searchBar.rx.text.orEmpty
//            .debounce(.milliseconds(300), scheduler: MainScheduler.instance)
//            .distinctUntilChanged()
//            .bind { [weak self] query in
//                self?.listener?.searchTextChanged(query)
//            }
//            .disposed(by: disposeBag)
//
//        // tableView
//        tableView.rx.modelSelected(Item.self)
//            .bind { [weak self] item in
//                self?.listener?.didSelectItem(item)
//            }
//            .disposed(by: disposeBag)
//            
//        tableView.dataSource = self
//    }
//
//    func display(items: [Item]) {
//        self.items = items
//        tableView.reloadData()
//    }
//}
//
//extension MainViewController: UITableViewDataSource {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { return items.count }
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let c = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
//        c.textLabel?.text = items[indexPath.row].title
//        return c
//    }
//}

import UIKit
import RIBs
import Domain
import SnapKit

protocol MainPresentableListener: AnyObject {
    func searchTextChanged(_ text: String?)
    func didSelectItem(_ item: Post)
    func logoutButtonTapped()
}

protocol MainViewControllable: ViewControllable {}

final class MainViewController: UIViewController,
                                MainPresentable,
                                MainViewControllable,
                                BaseViewControllable,
                                UISearchBarDelegate,
                                UITableViewDataSource,
                                UITableViewDelegate {
    
    weak var listener: MainPresentableListener?

    private let tableView = UITableView()
    private let searchBar = UISearchBar()
    
    private let button = UIButton(type: .system)
    
    private var items: [Post] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
        // 초기 검색 텍스트 없음 전달
        listener?.searchTextChanged(nil)
    }

    private func setupUI() {
        navigationItem.titleView = searchBar
        searchBar.delegate = self

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        
        tableView.backgroundColor = .systemMint
        
        button.setTitle("로그아웃", for: .normal)
        button.setTitleColor(UIColor.red, for: .normal)
        button.addTarget(self, action: #selector(logoutButtonTapped), for: .touchUpInside)
        
        view.addSubview(tableView)
        view.addSubview(button)
        
        button.snp.makeConstraints { make in
            make.top.equalTo(self.view).offset(50)
            make.right.equalTo(self.view)
        }
        
        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    

    // MARK: - UISearchBarDelegate

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        // 매번 텍스트 변경을 리스너에 전달
        listener?.searchTextChanged(searchText.isEmpty ? nil : searchText)
    }

    // MARK: - UITableViewDataSource & Delegate

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let c = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        c.textLabel?.text = items[indexPath.row].author.name
        return c
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedItem = items[indexPath.row]
        listener?.didSelectItem(selectedItem)
        tableView.deselectRow(at: indexPath, animated: true)
    }

    // MARK: - Public

    func display(items: [Post]) {
        self.items = items
        tableView.reloadData()
    }
    
    @objc func logoutButtonTapped() {
        self.listener?.logoutButtonTapped()
    }
}
