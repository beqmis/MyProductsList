//
//  CollectionViewController.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/25/25.
//

import Foundation
import UIKit
import SwiftUI
import Combine



class CollectionViewController: UIViewController {
    
    private lazy var productsCollectionView:UICollectionView = {
        let layout = createCompositionalLayout()
        
        let collectionview = UICollectionView(frame: .zero, collectionViewLayout: layout)
        
        collectionview.dataSource = self
        collectionview.delegate = self
        collectionview.translatesAutoresizingMaskIntoConstraints = false
        collectionview.register(CollectionVerticalCell.self, forCellWithReuseIdentifier: "CollectionVerticalCell")
        collectionview.register(CollectionHorizontalCell.self, forCellWithReuseIdentifier: "CollectionHorizontalCell")
        return collectionview
    }()
        
    private var viewModel: ProductViewModel
    
    init(viewModel: ProductViewModel) {
            self.viewModel = viewModel
            super.init(nibName: nil, bundle: nil)
        }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var cancellables = Set<AnyCancellable>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupCollectionView()
        
        viewModel.$withImageProducts
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.productsCollectionView.reloadSections(IndexSet(integer: 1))
            }
            .store(in: &cancellables)
        
        viewModel.$loadedImages
                    .receive(on: DispatchQueue.main)
                    .sink { [weak self] loadedImages in
                        guard let self = self else { return }
                        
                        for (productId, _) in loadedImages {
                            if let row = self.viewModel.withImageProducts.firstIndex(where: { $0.id == productId }) {
                                let indexPath = IndexPath(row: row, section: 1)
    
                                if self.productsCollectionView.indexPathsForVisibleItems.contains(indexPath) {
                                     self.productsCollectionView.reloadItems(at: [indexPath])
                                }
                            }
                        }
                    }
                    .store(in: &cancellables)
        
        viewModel.$errorAlert
            .compactMap { $0 }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] alert in
                self?.showAlert(with: alert)
                self?.viewModel.errorAlert = nil
            }.store(in: &cancellables)
        
        Task {
            await viewModel.fetchProducts()
        }
    }
    
    func setupCollectionView(){
        
        productsCollectionView.backgroundColor = .clear
        
        view.addSubview(productsCollectionView)
        NSLayoutConstraint.activate([
            productsCollectionView.topAnchor.constraint(equalTo: view.topAnchor),
            productsCollectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            productsCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            productsCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    private func showAlert(with errorData:ErrorDetails)
    {
        let alertController = UIAlertController(title: errorData.name, message: errorData.info, preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "OK", style: .default))
        
        present(alertController, animated: true)
    }
    
    func createCompositionalLayout() -> UICollectionViewLayout {
            return UICollectionViewCompositionalLayout { sectionIndex, environment in
                
                if sectionIndex == 0
                {
                    let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .estimated(100))
                    
                    let item = NSCollectionLayoutItem(layoutSize: itemSize)
                    
                    let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .estimated(100))
                    let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
                    
                    let section = NSCollectionLayoutSection(group: group)
                    section.interGroupSpacing = 10
                    section.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 10, bottom: 10, trailing: 10)
                    
                    return section
                }
                else{
                    let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
                    
                    let item = NSCollectionLayoutItem(layoutSize: itemSize)
                    
                    let groupSize = NSCollectionLayoutSize(widthDimension: .absolute(250), heightDimension: .absolute(150))
                    let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
                    
                    let section = NSCollectionLayoutSection(group: group)
                    section.interGroupSpacing = 10
                    section.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 10, bottom: 10, trailing: 10)
                    
                    section.orthogonalScrollingBehavior = .continuous
                    
                    return section
                    
                }
            }
        }
}

extension CollectionViewController:UICollectionViewDataSource,UICollectionViewDelegate{
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        2
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if section == 0{
            viewModel.basicProducts.count
        } else {
            viewModel.withImageProducts.count
        }

    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.section == 0{
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionVerticalCell", for: indexPath) as? CollectionVerticalCell else { fatalError() }
            
            let product = viewModel.basicProducts[indexPath.row]
            
            cell.configure(title: product.title, subTitleText: product.subTitle)
            
            return cell
        } else {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionHorizontalCell", for: indexPath) as? CollectionHorizontalCell else { fatalError() }
            
            let productImage = viewModel.withImageProducts[indexPath.row]
            
            let image = viewModel.loadedImages[productImage.id]
            cell.configure(
                name: productImage.title,
                image: image)
            
            viewModel.loadImages(for: productImage)
            
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        collectionView.deselectItem(at: indexPath, animated: true)
        
        if indexPath.section == 0
        {
            let product = viewModel.basicProducts[indexPath.row]
            
            let swiftUIview = ProductDetailsView(product: product)
            
            let hostingVCVertical = UIHostingController(rootView: swiftUIview)
            
            navigationController?.pushViewController(hostingVCVertical, animated: true)
            
        }
        else if indexPath.section == 1
        {
            let product2 = viewModel.withImageProducts[indexPath.row]
            
            let detailsViewModel = ProductDetailsViewModel(
                        originalProduct: product2,
                        imageLoader: viewModel.dataToImage
                    )
            
            let swiftUIviewHorizontal = ProductWithImageDetailsView(viewModel: detailsViewModel)
            
            let hostingVCHorizontal = UIHostingController(rootView: swiftUIviewHorizontal)
            
            navigationController?.pushViewController(hostingVCHorizontal, animated: true)
        }
    }
}

struct UIKitCollectionViewController: UIViewControllerRepresentable {
    
    @ObservedObject var viewModel: ProductViewModel
    
    typealias UIViewControllerType = UINavigationController
    
    func makeUIViewController(context: Context) -> UINavigationController {
        let vc = CollectionViewController(viewModel: viewModel)
        
        let navController = UINavigationController(rootViewController: vc)
        
        vc.title = "Products"

        return navController
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
        
    }
}


struct ProductProductsCollectionView: View {
    
    @State private var isProfileOpen:Bool = false
    @State private var isChatOpen:Bool = false
    
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var productViewModel = ProductViewModel(
            _dataLoader: LoadDataService(),
            _dataToModel: DataToModelService(),
            _dataToImage: DataToImageService()
        )
    
    @AppStorage("userTheme") private var userTheme: Theme = .light
    
    private let gigaChatAPIService = GigaChatAPIService()
    private let profuileStorage = ProfileStorage()
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.clear
                    .edgesIgnoringSafeArea(.all)
                    .background(.background)
                
                UIKitCollectionViewController(viewModel: productViewModel)
                    .edgesIgnoringSafeArea(.all)
                    .zIndex(1)
                
                NavigationLink(
                    destination: correctProfileDestinaton,
                    isActive: $isProfileOpen,
                    label: {EmptyView()}
                )
                .zIndex(2)
                
                if isChatOpen {
                    let chatViewModel = GigaChatViewModel(
                        _products: productViewModel.basicProducts,
                        _gigaChatAPIService: gigaChatAPIService
                    )
                    
                    GigaChatView(viewModel: chatViewModel, dismissAction: {
                        withAnimation(.easeInOut(duration: 0.3))
                        {
                            isChatOpen = false
                        }
                    })
                    .transition(.move(edge: .leading))
                    .zIndex(3)
                }
            }
                
                .toolbar
                {
                    ToolbarItem(placement: .navigationBarLeading) {
                        gigaChatButton
                        
                    }
                    ToolbarItem(placement: .navigationBarTrailing)
                    {
                        profileButton
                    }
                }
                .onChange(of: authViewModel.currentUser) {newValue in
                    if newValue == nil {
                        isProfileOpen = false
                    }
                }
        }
        .tint(.primary)
    }
    
    @ViewBuilder
    private var correctProfileDestinaton: some View {
        if let _ = authViewModel.currentUser{
            let profileViewModel = ProfileViewModel(authViewModel: authViewModel, storage: profuileStorage)
            ProfileView(profileViewModel: profileViewModel)
        } else {
            AuthViewController(viewModel: authViewModel, onAuthSuccess: {
                isProfileOpen = false
            })
        }
    }
    
    var profileButton:some View {
        Button()
        {
            isProfileOpen.toggle()
            print("open Profile",isProfileOpen)

        } label: {
            Image(systemName: "person.crop.circle.fill")
        }
        .font(.system(size: 35))
        .foregroundColor(.primary)
    }
    var gigaChatButton:some View {
        Button()
        {
            withAnimation(.easeInOut(duration: 0.3)) {
                isChatOpen.toggle()
            }
            print("gigachat tapped")
        } label: {
            if isChatOpen {
                Image(systemName: "return.right")
            } else {
                Image(systemName: "brain")
            }
        }
        .font(.system(size: 28))
        .foregroundColor(.primary)
    }
}


#Preview {
    ProductProductsCollectionView()
}
