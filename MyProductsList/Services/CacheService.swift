//
//  CacheService.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/22/25.
//

import Foundation


final class CacheService
{
    private let fileManager = FileManager.default
    private let cacheDirectory: URL
    
    init(directoryName: String = "App Cache") {
        let urls = fileManager.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        
        self.cacheDirectory = urls.appendingPathComponent(directoryName)
        try? fileManager.createDirectory(at: cacheDirectory, withIntermediateDirectories: true)
    }
    
    func getCachedata(for key: String) -> Data?
    {
        let fileURL = cacheDirectory.appendingPathComponent(hashString(key))
        return try? Data(contentsOf: fileURL)
    }
    
    func saveCachedata(_ data: Data, for key: String)
    {
        let fileURL = cacheDirectory.appendingPathComponent(hashString(key))
        try? data.write(to: fileURL)
    }
    
    private func hashString(_ input: String) -> String {
        return Data(input.utf8).base64EncodedString()
                .replacingOccurrences(of: "/", with: "_")
    }
}
