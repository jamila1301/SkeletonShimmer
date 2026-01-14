//
//  HomeTableViewCell.swift
//  SkeletonLoading
//
//  Created by Jamila Mahammadli on 14.01.26.
//

import UIKit
import SnapKit

final class HomeTableViewCell: UITableViewCell {
    
    private var isSkeletonMode = true
    
    private let bobImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFill
        v.clipsToBounds = true
        v.layer.cornerRadius = 8
        return v
    }()
    
    private let bobNameLabel: UILabel = {
        let v = UILabel()
        v.textColor = .black
        v.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        v.numberOfLines = 1
        v.textAlignment = .left
        return v
    }()
    
    private let bobGenderLabel: UILabel = {
        let v = UILabel()
        v.textColor = .black
        v.font = UIFont.systemFont(ofSize: 12)
        v.numberOfLines = 1
        v.textAlignment = .left
        return v
    }()
    
    private let bobHairLabel: UILabel = {
        let v = UILabel()
        v.textColor = .black
        v.font = UIFont.systemFont(ofSize: 12)
        v.numberOfLines = .zero
        v.textAlignment = .left
        return v
    }()
    
    private let bobFirstEpisodesLabel: UILabel = {
        let v = UILabel()
        v.textColor = .black
        v.font = UIFont.systemFont(ofSize: 12)
        v.numberOfLines = .zero
        v.textAlignment = .left
        return v
    }()
    
    private let leftStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 4
        v.distribution = .fillEqually
        return v
    }()
    
    private let topStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 10
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 10
        return v
    }()
    
    private let mainView: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 14
        v.backgroundColor = .white
        return v
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        if isSkeletonMode {
            showSkeleton()
        } else {
            hideSkeleton()
        }
    }
    
    private func setupUI() {
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 14
        contentView.addSubview(mainView)
        
        mainView.addSubview(mainStackView)
        
        [bobNameLabel, bobGenderLabel, bobHairLabel].forEach { v in
            leftStackView.addArrangedSubview(v)
        }
        
        [bobImageView, leftStackView].forEach { v in
            topStackView.addArrangedSubview(v)
        }
        
        [topStackView, bobFirstEpisodesLabel].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        bobImageView.snp.makeConstraints { make in
            make.width.equalTo(88)
            make.height.equalTo(103)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(12)
        }
        
        mainView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(12)
        }
    }
    
    private func showSkeleton() {
        [bobImageView, bobNameLabel, bobGenderLabel, bobHairLabel, bobFirstEpisodesLabel].forEach { v in
            v.startSkeleton()
        }
    }
    
    private func hideSkeleton() {
        [bobImageView, bobNameLabel, bobGenderLabel, bobHairLabel, bobFirstEpisodesLabel].forEach { v in
            v.stopSkeleton()
        }
    }
}

extension HomeTableViewCell {
    struct Item {
        let imageUrl: String
        let name: String
        let gender: String
        let hair: String
        let firstEpisode: String
        let isLoading: Bool
        
        static var mock: Self {
            .init(imageUrl: "", name: "", gender: "", hair: "", firstEpisode: "", isLoading: true)
        }
    }
    
    func configure(item: Item) {
        isSkeletonMode = item.isLoading
        bobImageView.downloadImage(from: item.imageUrl)
        bobNameLabel.text = item.name
        bobGenderLabel.text = "Gender: \(item.gender)"
        bobHairLabel.text = "Hair: \(item.hair)"
        bobFirstEpisodesLabel.text = "First Episode: \(item.firstEpisode)"
    }
}
