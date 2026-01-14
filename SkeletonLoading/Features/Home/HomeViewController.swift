//
//  HomeViewController.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import UIKit
import SnapKit

class HomeViewController: UIViewController {
    
    private let viewModel: HomeViewModel
    
    private lazy var tableView: UITableView = {
        let v = UITableView()
        v.backgroundColor = .secondarySystemBackground
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.separatorStyle = .none
        v.delegate = self
        v.dataSource = self
        v.register(HomeTableViewCell.self, forCellReuseIdentifier: HomeTableViewCell.identifier)
        return v
    }()
    
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel.delegate = self
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .secondarySystemBackground
        view.addSubview(tableView)
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(20)
        }
    }
    
}

extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.cellType.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: HomeTableViewCell.identifier, for: indexPath) as? HomeTableViewCell {
            let item = viewModel.cellType[indexPath.row]
            cell.configure(item: item)
            cell.selectionStyle = .none
            cell.backgroundColor = .secondarySystemBackground
            return cell
        }
        return UITableViewCell()
    }
}

extension HomeViewController: HomeViewModelDelegate {
    func reloadTableView() {
        tableView.reloadData()
    }
}
