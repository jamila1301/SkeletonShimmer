//
//  HomeRouter.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import UIKit

protocol HomeRouterProtocol {
    var view: UIViewController? { get set }
}

final class HomeRouter: HomeRouterProtocol {
    weak var view: UIViewController? = nil
}
