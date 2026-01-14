//
//  NetworkError.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import Foundation

struct NetworkError: Decodable, Error {
    let error: CustomError
    
    struct CustomError: Decodable {
        let message: String
    }
}
