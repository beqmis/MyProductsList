//
//  CollectionHorizontalCell.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/26/25.
//

import Foundation
import UIKit


class CollectionHorizontalCell:UICollectionViewCell {
    
    
    override func layoutSubviews() {
        super.layoutSubviews()

    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        productImage.image = nil
        title.text = nil
        imageLoadingIndicator.stopAnimating()
    }
    
    lazy var title:UILabel = {
        let label = UILabel()
        label.textColor = .label
        label.font = .systemFont(ofSize: 17, weight: .medium)
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
        
    }()
    
    lazy var productImage:UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .systemGray
        return imageView
    }()
    
    lazy var imageLoadingIndicator:UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.layer.cornerRadius = 8
        contentView.backgroundColor = .systemGray5
        
        contentView.addSubview(productImage)
        contentView.addSubview(title)
        contentView.addSubview(imageLoadingIndicator)
        
        let padding:CGFloat = 10
        NSLayoutConstraint.activate([
            productImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: padding),
            productImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -padding),
            productImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            productImage.heightAnchor.constraint(equalToConstant: 80),
            
            title.topAnchor.constraint(equalTo: productImage.bottomAnchor, constant: 10),
            title.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            title.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -padding),
            title.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -padding),
            title.heightAnchor.constraint(equalToConstant: 20),
            
            imageLoadingIndicator.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageLoadingIndicator.centerYAnchor.constraint(equalTo: productImage.centerYAnchor)
        ])
    }
    
    func configure(name:String, image:UIImage?)
    {
        title.text = name
        
        if let image = image
        {
            productImage.image = image
            productImage.tintColor = nil
            imageLoadingIndicator.stopAnimating()
        } else {
            print("error image not found")
            imageLoadingIndicator.startAnimating( )
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
