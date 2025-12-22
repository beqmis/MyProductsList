//
//  ProductDetailsViewModel.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/25/25.
//

import Foundation
import UIKit

@MainActor
class ProductDetailsViewModel:ObservableObject
{
    
    @Published var title:String = ""
    @Published var subTitle:String = ""
    @Published var image: UIImage? = nil
    
    private let imageLoader:ImageLoaderProtocol
    let originalProduct:Product
    
    init(originalProduct: Product,imageLoader:ImageLoaderProtocol) {
        self.originalProduct = originalProduct
        self.imageLoader = imageLoader
        
        self.title = originalProduct.title
        self.subTitle = originalProduct.subTitle
        
        fetchImage()
    }
    
    func fetchImage()
    {
        guard let urlString = originalProduct.photoAssetName else {return}
        
        Task {
            
            do {
                let loadedImage = try await self.imageLoader.loadImage(from: urlString)
                
                self.image = loadedImage
                
            }
            catch {
                print("error \(originalProduct.title)")
            }
        }
    }
    
    
    
    func saveData()
    {
        
    }
    
}
