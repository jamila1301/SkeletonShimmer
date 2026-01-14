//
//  UIView+Skeleton.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import UIKit

extension UIView {
    
    func startSkeleton() {
        
        let gradient = CAGradientLayer()
        gradient.masksToBounds = true
        
        var radius: CGFloat = 0
        
        if let firstSublayerRadius = layer.sublayers?.first?.cornerRadius {
            radius = firstSublayerRadius
        } else {
            radius = 5
        }
        
        gradient.cornerRadius = radius
        
        gradient.colors = [
            UIColor.systemGray5.cgColor,
            UIColor.systemGray4.cgColor,
            UIColor.systemGray5.cgColor
        ]
        gradient.startPoint = CGPoint(x: 0, y: 0.5)
        gradient.endPoint = CGPoint(x: 1, y: 0.5)
        gradient.name = "My skeleton"
        gradient.locations = [0, 0.5, 1]
        gradient.frame = bounds
        layer.insertSublayer(gradient, at: 0)
        
        let animation = CABasicAnimation(keyPath: "locations")
        animation.fromValue = [-1, -0.5, 0]
        animation.toValue = [1, 1.5, 2]
        animation.duration = 1.2
        animation.repeatCount = .infinity
        gradient.add(animation, forKey: "shimmer")
    }
    
    func stopSkeleton() {
        layer.sublayers?.removeAll(where: { $0.name == "My skeleton" })
    }
}
