//
//  ProductCellView.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/20/25.
//

import Foundation
import SwiftUI

struct ProductCellType1View:View {
    
    let product:Product
    
    
    var body: some View {
        VStack{
            
            Text(product.title)
            .font(.headline)
                
            Spacer()
            
//            Text("$\(product.price!, specifier: "%.2f")")
            
        }
        .padding()
        .frame(width: 180,height: 180)
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
        .background(Color.blue.opacity(0.2))
    }
}

#Preview {
    ProductCellType1View(product: Product(title: "Яблоки",subTitle:"test"))
}
