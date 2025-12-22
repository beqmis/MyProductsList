//
//  DataToImageService.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/6/25.
//

import Foundation
import UIKit

final class DataToImageService:ImageLoaderProtocol{
    
    private let fileMabager = FileManager.default
    private let cacheManager = CacheService(directoryName: "Images")
    
    func loadImage(from urlString: String) async throws -> UIImage? {
        
        if let cacheData = cacheManager.getCachedata(for: urlString)
        {
            let image = UIImage(data: cacheData)
            return image
        }
        
        guard let url = URL(string: urlString) else {
            return nil
        }
        
        let (data,_) = try await URLSession.shared.data(from: url)
        
        cacheManager.saveCachedata(data, for: urlString)
        
        return UIImage(data: data)
    }
    
}

protocol ImageLoaderProtocol {
    func loadImage(from urlString: String) async throws -> UIImage?
}
