//
//  NetworkService.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

protocol BobNetworkServiceProtocol {
    func fetchCharacters() async throws -> [BobCharacter]
}

final class BobService: BobNetworkServiceProtocol {
    
    static let shared = BobService()
    
    private let apiService: BobAPIService = URLSessionBobAdapter()
    
    func fetchCharacters() async throws -> [BobCharacter] {
        return try await apiService.fetchCharacters()
    }
}
