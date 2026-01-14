//
//  EndPointType.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import Foundation

protocol EndPointType {
    var baseUrl: URL { get }
    var path: String { get }
    var httpMethod: HTTPMethod { get }
    var task: HTTPTask { get }
    var headers: [String: String]? { get }
}

enum HTTPTask {
    case plainRequest
    case requestWithURL(params: [String: Any]?)
    case requestWithBody(params: [String: Any]?)
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}
