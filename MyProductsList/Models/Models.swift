//
//  Models.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/20/25.
//

import Foundation
import UIKit

struct Product:Codable,Identifiable,Hashable
{
        var id = UUID()
        var title: String
        var subTitle:String
    
        var photoAssetName: String?
    
    init(title: String, subTitle: String) {
        self.title = title
        self.subTitle = subTitle
        self.photoAssetName = nil
    }
    
    init(title:String,subTitle:String,photoAssetName:String)
    {
        self.title = title
        self.subTitle = subTitle
        self.photoAssetName = photoAssetName
    }
    
    private enum CodingKeys: String, CodingKey {
        case title
        case subTitle = "description"
        case photoAssetName = "imageURL"
    }
}

struct ErrorDetails
{
    let name:String
    let info:String
}

struct LoginData:Codable,Hashable
{
    var login: String
    var password: String
    var isLoggedIn: Bool = false
}

struct ProfileData:Hashable
{
    var nickName:String
    var profileImageData:Data?
}


struct GigaChatResponse: Decodable {
    let choices: [Choice]
}

struct Choice: Decodable {
    let message: Message
}

struct Message: Decodable {
    let content: String
    let role: String
}

