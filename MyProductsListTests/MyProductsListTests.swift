//
//  MyProductsListTests.swift
//  MyProductsListTests
//
//  Created by Яков Демиденко on 12/19/25.
//

import Testing
import Foundation
import SwiftUI

@testable import MyProductsList

struct DataToModelServiceTest {
    
    struct TestProduct: Codable, Equatable{
        var id = 1
        var title: String
        var subTitle:String
        
        var photoAssetName: String?
        
        private enum CodingKeys: String, CodingKey {
            case title
            case subTitle = "description"
            case photoAssetName = "imageURL"
        }
    }
    
    @Test func whenJsonProvided_thenReturnSuccesfulDecoded() async throws {
        //arrnge
        let sut = DataToModelService()
        let json = """
            {
                "title": "911",
                "description": "Легендарный спортивный автомобиль Porsche 911 с задним расположением двигателя и уникальным дизайном.",
                "imageURL": "https://gitverse.ru/api/repos/sber-ios/hse-2025q4-hw2/raw/branch/master/assets/911.jpg"
              }
            """
        let jsonData = json.data(using: .utf8)!
        
        let expectedProduct = TestProduct(id:1,title: "911", subTitle: "Легендарный спортивный автомобиль Porsche 911 с задним расположением двигателя и уникальным дизайном.",photoAssetName: "https://gitverse.ru/api/repos/sber-ios/hse-2025q4-hw2/raw/branch/master/assets/911.jpg")
        
        //act
        let prod = try sut.decode(TestProduct.self, from: jsonData)
        
        //assert
        #expect(prod == expectedProduct)
    }
    
    struct ProfileViewModelTest {
        
        
        class MockStorage:ProfileStorageProtocol
        {
            var savedName:String?
            var savedImage:Data?
            func saveName(_ name: String) {
                savedName = name
            }
            
            func loadName() -> String? {
                return savedName
            }
            
            func saveImage(_ data: Data) {
                savedImage = data
            }
            
            func loadImage() -> Data? {
                return savedImage
            }
            
            
        }
        
        @Test func whenNameEnteredthenSaveToUserDefaults() {
            //arrange
            let mock = MockStorage()
            let authVM = AuthViewModel()
            
            let sut = ProfileViewModel(authViewModel: authVM, storage: mock)
            //act
            sut.name = "Test"
            sut.saveName()
            
            //assert
            #expect(mock.savedName == "Test")
        }
        
        @Test func whenImageDataEnteredthenSaveToDocumentsDirectory() {
            //arrange
            let mock = MockStorage()
            let authVM = AuthViewModel()
            
            let sut = ProfileViewModel(authViewModel: authVM, storage: mock)
            
            let testImage = UIImage(systemName: "brain")!
            let data = testImage.pngData()!
            //act
            mock.saveImage(data)
            //assert
            #expect(mock.savedImage != nil)
            #expect(mock.savedImage == data)
        }
    }
    
}
