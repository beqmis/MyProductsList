//
//  ProfileStorage.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/19/25.
//

import Foundation

final class ProfileStorage:ProfileStorageProtocol {
    
    private let nameKey = "user_nickname_key"
    private let photoName = "profile_avatar.png"
    
    private var getDocumentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    func saveName(_ name: String) {
        UserDefaults.standard.set(name, forKey: nameKey)
    }
    
    func loadName() -> String? {
        UserDefaults.standard.string(forKey: nameKey)
    }
    
    func saveImage(_ data: Data) {
        let url = getDocumentsDirectory.appendingPathComponent(photoName)
        try? data.write(to: url, options: .atomic)
    }
    
    func loadImage() -> Data? {
        let url = getDocumentsDirectory.appendingPathComponent(photoName)
        return try? Data(contentsOf: url)
    }
}


protocol ProfileStorageProtocol {
    func saveName(_ name:String)
    func loadName() -> String?
    
    func saveImage(_ data:Data)
    func loadImage() -> Data?
}
