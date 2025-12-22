//
//  ProductCellType2View.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/24/25.
//

import Foundation
import SwiftUI


struct ProductCellType2View:View {
    
    let product:Product
    
    
    var body: some View {
        VStack(alignment: .center)  {
            
            Image(product.photoAssetName!)
                .resizable()
                .scaledToFit()
                .padding()
                
            
            Text(product.title)
            .font(.headline)
            
//            Text("Цена: $\(Int(product.price!))")
//                .foregroundColor(.secondary)
            
        }
        .padding()
        .frame(width: 250,height: 200)
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
        .background(Color.blue.opacity(0.2))
    }
}

#Preview {
    ProductCellType2View(product: Product(title: "Porsche 911",subTitle:"wow",photoAssetName: "911.jpg"))
}
