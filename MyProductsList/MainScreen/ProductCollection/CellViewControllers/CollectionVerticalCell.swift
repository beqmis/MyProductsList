//
//  CollectionVerticalCell.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/26/25.
//

import Foundation
import UIKit

class CollectionVerticalCell: UICollectionViewCell {
    
    
    override func layoutSubviews() {
        super.layoutSubviews()
        

    }
    
    
    lazy var title:UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 17, weight: .medium)
        label.numberOfLines = 1
        return label
    }()
    
    lazy var subTitle:UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 17, weight: .medium)
        label.numberOfLines = 3
        label.textColor = .secondaryLabel
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.layer.cornerRadius = 10
        contentView.backgroundColor = .systemGray5
        
        contentView.addSubview(title)
        contentView.addSubview(subTitle)
        
        let padding:CGFloat = 10
        
        NSLayoutConstraint.activate([
            title.topAnchor.constraint(equalTo: contentView.topAnchor, constant: padding),
            title.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            title.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -padding),
            
            
            subTitle.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 12),
            subTitle.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            subTitle.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -padding),
            subTitle.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -padding)
            ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(title titleText: String, subTitleText: String) {
            title.text = titleText
            subTitle.text = subTitleText
        }
    
    
    
}
