//
//  LoadDataService.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/6/25.
//

import Foundation



final class LoadDataService:DataLoaderProtocol {
    
    private let session: URLSession = .shared
    private let cacheManager = CacheService(directoryName: "JSONData")
    
    func loadData(from url: URL) async throws -> Data {
        let cacheKey = url.absoluteString
        
        if let cacheData = cacheManager.getCachedata(for: cacheKey) {
            print("get from cache\(url.lastPathComponent)")
            return cacheData
        }
        
        let (data, _) = try await session.data(from: url)
        
        cacheManager.saveCachedata(data, for: cacheKey)
        
        return data
    }
}

protocol DataLoaderProtocol {
    func loadData(from url:URL) async throws -> Data
}
