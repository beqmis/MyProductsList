//
//  GigaChatView.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/13/25.
//

import Foundation
import SwiftUI
import UIKit


struct GigaChatView: View {
    
    @StateObject var viewModel:GigaChatViewModel
    
    var dismissAction:() -> Void
    
    @AppStorage("userTheme") private var userTheme:Theme = .light
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        NavigationStack{
            GigaChatViewControllerRepresentable(viewModel: viewModel)
                .edgesIgnoringSafeArea(.all)
        }
                .background(userTheme.color(colorScheme))
                .edgesIgnoringSafeArea(.all)
    }
}

struct GigaChatViewControllerRepresentable:UIViewControllerRepresentable {
    
    @ObservedObject var viewModel: GigaChatViewModel
    
    typealias UIViewControllerType = GigaChatViewController
    
    func makeUIViewController(context: Context) -> GigaChatViewController {
        let vc = GigaChatViewController(viewModel: viewModel)
        
        return vc
    }
    
    func updateUIViewController(_ uiViewController: GigaChatViewController, context: Context) {
        
    }
}

#Preview {
    let mockProducts = [
        Product(title: "Молоко", subTitle: "3.2%"),
        Product(title: "Яйца", subTitle: "10 шт."),
        Product(title: "Мука", subTitle: "пшеничная")
    ]
    let mockApiService = GigaChatAPIService()
    
    let mockViewModel = GigaChatViewModel(_products: mockProducts, _gigaChatAPIService: mockApiService)
    
    return GigaChatView(viewModel: mockViewModel, dismissAction: {})
}
