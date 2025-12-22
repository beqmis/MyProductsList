//
//  ProductDetailsView.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/22/25.
//

import Foundation
import SwiftUI

struct ProductDetailsView:View {
    
    let product:Product
    
    var body: some View {
        VStack {
            Text(product.title)
                .font(.largeTitle)
                }
    }
}

#Preview {
    ProductDetailsView(product: .init(title: "Тестовый продукт",subTitle: "smth"))
}
