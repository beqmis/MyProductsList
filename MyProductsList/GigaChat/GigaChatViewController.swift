//
//  GigaChatViewController.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/13/25.
//

import Foundation
import UIKit
import SwiftUI
import Combine

final class GigaChatViewController:UIViewController {
    
    private var viewModel:GigaChatViewModel
    private var cancellables: Set<AnyCancellable> = []
    
    init(viewModel: GigaChatViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        setupUI()
        
        
        viewModel.$isLoaded
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isLoaded in
                if isLoaded
                {
                    self?.makeRecepiButton.isEnabled = false
                    self?.loadingIndicator.startAnimating()
                } else
                {
                    self?.makeRecepiButton.isEnabled = true
                    self?.loadingIndicator.stopAnimating()
                }
            }
            .store(in: &cancellables)
        
        viewModel.$recipeText
            .receive(on: DispatchQueue.main)
            .sink { [weak self] text in
                self?.gigaChatTextView.text = text
            }
            .store(in: &cancellables)
        
    }
    
    private var makeRecepiButton:UIButton =
    {
        let button = UIButton(type: .system)
        button.setTitle("Составить рецепт", for: .normal)
        button.backgroundColor = .systemGray5
        button.layer.cornerRadius = 10
        button.setTitleColor(.label, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    @objc
    private func makeRequest()
    {
        viewModel.fetchRecipe( )
    }
    
    private var gigaChatTextView:UITextView =
    {
        let textView = UITextView()
        textView.backgroundColor = .clear
        textView.isEditable = false
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.font = UIFont.systemFont(ofSize: 20)
        
        textView.textColor = .label
        
        textView.layer.cornerRadius = 0
        textView.layer.borderWidth = 2
        textView.layer.borderColor = UIColor.label.cgColor
        
        textView.textContainerInset = UIEdgeInsets(top: 10, left: 5, bottom: 15, right: 5)
        
        return textView
    }()
    
    private let loadingIndicator: UIActivityIndicatorView = {
            let indicator = UIActivityIndicatorView(style: .large)
            indicator.hidesWhenStopped = true
            indicator.translatesAutoresizingMaskIntoConstraints = false
            return indicator
        }()
    
    private func setupUI()
    {
        view.addSubview(gigaChatTextView)
        view.addSubview(makeRecepiButton)
        view.addSubview(loadingIndicator)
        
        makeRecepiButton.addTarget(self, action: #selector(makeRequest), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            gigaChatTextView.topAnchor.constraint(equalTo: makeRecepiButton.bottomAnchor,constant: 20),
            gigaChatTextView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            gigaChatTextView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            gigaChatTextView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            makeRecepiButton.topAnchor.constraint(equalTo:view.topAnchor,constant: 100),
            makeRecepiButton.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 100),
            makeRecepiButton.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -100),
            //makeRecepi.bottomAnchor.constraint(equalTo: view.bottomAnchor,constant: -100)
            makeRecepiButton.heightAnchor.constraint(equalToConstant: 50),
            
            loadingIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: gigaChatTextView.centerYAnchor)
            ])
    }
}

#Preview {
    let mockProducts = [
        Product(title: "Молоко", subTitle: "3.2%"),
        Product(title: "Яйца", subTitle: "10 шт."),
        Product(title: "Мука", subTitle: "пшеничная")
    ]
    let mockApiService = GigaChatAPIService()
    
    let mockViewModel = GigaChatViewModel(_products: mockProducts, _gigaChatAPIService: mockApiService)
    
    return GigaChatView(viewModel: mockViewModel, dismissAction: {})
}
