//
//  APIService.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

protocol BobAPIService {
    func fetchCharacters() async throws -> [BobCharacter]
}

final class URLSessionBobAdapter: BobAPIService {
    
    private let router = Router<BobEndPoint>()
    
    func fetchCharacters() async throws -> [BobCharacter] {
        return try await router.request(.characters)
    }
}
