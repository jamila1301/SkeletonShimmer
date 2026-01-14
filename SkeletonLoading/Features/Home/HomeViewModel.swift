//
//  HomeViewModel.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import Foundation

protocol HomeViewModelDelegate: AnyObject {
    func reloadTableView()
}

@MainActor
final class HomeViewModel {
    
    private let router: HomeRouterProtocol
    
    weak var delegate: HomeViewModelDelegate?
    
    private(set) var cellType: [HomeTableViewCell.Item] = [
        .mock,
        .mock,
        .mock,
        .mock,
        .mock
    ]
    
    init(router: HomeRouterProtocol) {
        self.router = router
        startLoadingWithDelay()
    }
    
    private func startLoadingWithDelay() {
        delegate?.reloadTableView()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [weak self] in
            Task {
                await self?.fetchBob()
            }
        }
    }
    
    private func fetchBob() async {
        do {
            let characters = try await BobService.shared.fetchCharacters()
            
            let items = characters.map {
                HomeTableViewCell.Item(
                    imageUrl: $0.image,
                    name: $0.name,
                    gender: $0.gender ?? "-",
                    hair: $0.hair ?? "-",
                    firstEpisode: $0.firstEpisode ?? "-",
                    isLoading: false
                )
            }
            
            self.cellType = items
            delegate?.reloadTableView()
            
        } catch {
            print(error.localizedDescription)
        }
    }
}
