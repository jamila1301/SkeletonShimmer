//
//  BobEndPoint.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import Foundation

enum BobEndPoint {
    case characters
}

extension BobEndPoint: EndPointType {
    
    var baseUrl: URL {
        return URL(string: "https://bobsburgers-api.herokuapp.com/")!
    }
    
    var path: String {
        switch self {
        case .characters:
            return "characters"
        }
    }
    
    var httpMethod: HTTPMethod {
        return .get
    }
    
    var task: HTTPTask {
        return .plainRequest
    }
    
    var headers: [String : String]? {
        return nil
    }
}
