//
//  MyProductsListApp.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 11/20/25.
//

import SwiftUI

@main
struct MyProductsListApp: App {
    
    @AppStorage("userTheme") private var userTheme: Theme = .light

    var body: some Scene {
        WindowGroup {
            ProductProductsCollectionView()
                .preferredColorScheme(userTheme.colorScheme)
        }
    }
}
