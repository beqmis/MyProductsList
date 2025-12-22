//
//  ProductWithImageDetailsView.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/25/25.
//

import Foundation
import SwiftUI

struct ProductWithImageDetailsView: View {
    
    //let product: Product
    
    @StateObject var viewModel:ProductDetailsViewModel
    
    init(viewModel: ProductDetailsViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        Spacer()
        VStack(alignment: .leading){
            
            if let image = viewModel.image {
                Image(uiImage:image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 250)
                    .cornerRadius(8)
            } else
            {
                Image(systemName: "car.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 250)
                    .cornerRadius(8)
            }

            
            TextField("Название продукта",text: $viewModel.title)
                .font(.system(size: 40, weight: .bold, design: .default))
            
            TextEditor(text: $viewModel.subTitle)
                .font(.system(size: 20, weight: .medium, design: .default))
                .padding(.top, 5)
                .padding(.bottom, 5)
            
        }
        .padding(.leading)
        
        Spacer()
        
        Button("Сохранить")
        {
            print("save")
            viewModel.saveData()
        }
        .buttonStyle(PlainButtonStyle())
        .font(.system(size: 30, weight: .bold, design: .default))
        .padding(18)
        .border(Color.black,width: 5)
        .cornerRadius(10)
    }
}
