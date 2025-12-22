//
//  ProductViewModel.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/20/25.
//

import Foundation
import UIKit

@MainActor
class ProductViewModel:ObservableObject
{
    @Published var basicProducts: [Product] = createMockBasicProducts()
    @Published var withImageProducts: [Product] = []
    
    @Published var loadedImages: [UUID: UIImage] = [:]
    
    @Published var titleText: String = ""
    @Published var subTitleText:String = ""
    
    @Published var errorAlert:ErrorDetails? = nil
    
    
    private let dataLoader:DataLoaderProtocol
    private let dataToModel:DataToModelProtocol
    let dataToImage:ImageLoaderProtocol
    
    private let productsURL = URL(string: "https://gitverse.ru/api/repos/sber-ios/hse-2025q4-hw2/raw/branch/master/assets/data.json")
    
    init(_dataLoader: DataLoaderProtocol, _dataToModel:DataToModelProtocol,_dataToImage:ImageLoaderProtocol)
    {
        self.dataLoader = _dataLoader
        self.dataToModel = _dataToModel
        self.dataToImage = _dataToImage
    }
    
    func fetchProducts() async
    {
        
        guard let url = productsURL else {
            self.errorAlert = ErrorDetails(name: "URL Error", info: "URL is nil")
            return
        }
        do {
            let rawData = try await dataLoader.loadData(from: url)
            
            let decoderProducts = try dataToModel.decode([Product].self, from: rawData)
            
            self.withImageProducts = decoderProducts
        }
        catch {
            let errorData:ErrorDetails
            if let urlError = error as? URLError {
                errorData = ErrorDetails(name: "URLError", info: "Server problem (\(urlError.code.rawValue))")
            } else if error is DecodingError {
                errorData = ErrorDetails(name: "DecodingError", info: "Problem with Decoding or format of JSON. Please check the data.")
            } else {
                errorData = ErrorDetails(name: "Other Error", info: "Some error opeared")
            }
            self.errorAlert = errorData
        }
        
    }
    
    func loadImages(for product: Product)
    {
        
        guard self.loadedImages[product.id] == nil,
              let urlString = product.photoAssetName
        else {
            return
        }
        
        Task { [weak self] in //guard let self = self else { return }
            
            do {
                guard let image = try await self?.dataToImage.loadImage(from: urlString) else {return}
                
                self?.loadedImages[product.id] = image
            }
            catch {
                print("error \(product.title)")
                
            }
        }
    }
    
    static func createMockBasicProducts() -> [Product] {
        return [
            Product(title: "Яблоки",subTitle:"свежие"),
            Product(title: "Бананы",subTitle:"молодые"),
            Product(title: "Молоко 3.2%",subTitle:"корьвье"),
            Product(title: "Хлеб Бородинский",subTitle:"четкий"),
            Product(title: "Сыр Гауда",subTitle:"нормик"),
            Product(title: "Яйца (10 шт.)",subTitle:"большие"),
            Product(title: "Кофе Арабика 250г",subTitle:"черный"),
        ]
    }
}
