//
//  KeychainService.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/21/25.
//

import Foundation



final class KeychainService:KeychainServiceProtocol
{
    func save(key: String, data: Data) {
        let deletequery:[String:Any] =
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrAccount as String: key]
        
        SecItemDelete(deletequery as CFDictionary)
        
        let addquery:[String:Any] =
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrAccount as String: key,
         kSecValueData as String: data]
        
        SecItemAdd(addquery as CFDictionary, nil)
    }
    
    func load(key: String) -> Data? {
        let loadquery:[String:Any] =
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrAccount as String: key,
         kSecReturnData as String: true,
         kSecMatchLimit as String: kSecMatchLimitOne]
        
        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(loadquery as CFDictionary, &dataTypeRef)
        
        return status == errSecSuccess ? (dataTypeRef as? Data) : nil
    }
}


protocol KeychainServiceProtocol
{
    func save(key:String,data:Data)
    
    func load(key:String) -> Data?
}
