//
//  ProfileViewModel.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/9/25.
//

import Foundation
import SwiftUI
import PhotosUI



final class ProfileViewModel:ObservableObject {
    
    var authViewModel:AuthViewModel
    private let storage:ProfileStorageProtocol
    
    @Published var imageSelection: PhotosPickerItem? = nil {
        didSet {
            if let imageSelection {
                loadTransferable(from: imageSelection)
            }
        }
    }
    @Published var profileImage: Image?
    @Published var name:String = ""
    
    init(authViewModel: AuthViewModel,storage:ProfileStorageProtocol) {
        self.authViewModel = authViewModel
        self.storage = storage
        
        loadProfileData()
    }
    
    func logout() {
        authViewModel.logout()
    }
    
    func saveName()
    {
        storage.saveName(name)
    }
    
    private func loadProfileData() {
        self.name = storage.loadName() ?? "my name"
        if let data = storage.loadImage(), let uiImage = UIImage(data: data) {
            self.profileImage = Image(uiImage: uiImage)
        }
    }
    
    private func loadTransferable(from imageSelection: PhotosPickerItem){
        imageSelection.loadTransferable(type: Data.self) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let data?):
                    if let uiImage = UIImage(data: data) {
                        self.profileImage = Image(uiImage: uiImage)
                        self.storage.saveImage(data)
                    }
                default: break
                }
            }
        }
    }
}

enum PhotoPickerError: Error {
    case failedToLoad
    case unsupportedPlatform
}

struct PhotoTransferable: Transferable {
    let image: Image
    
    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(importedContentType: .image) { data in
            #if canImport(UIKit)
            guard let uiImage = UIImage(data: data) else {
                throw PhotoPickerError.failedToLoad
            }
            return PhotoTransferable(image: Image(uiImage: uiImage))
            #else
            throw PhotoPickerError.unsupportedPlatform
            #endif
        }
    }
}
