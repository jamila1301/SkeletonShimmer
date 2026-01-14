//
//  UIImageView+.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import UIKit
import Kingfisher

extension UIImageView {
    func downloadImage(from url: String) {
        guard let url = URL(string: url) else { return }
        self.kf.setImage(with: url)
    }
}
