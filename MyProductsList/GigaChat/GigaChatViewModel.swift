//
//  GigaChatViewModel.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/13/25.
//

import Foundation


final class GigaChatViewModel:ObservableObject {
    
    @Published var isLoaded:Bool = false
    
    @Published var recipeText:String = "Нажмите 'Составить рецепт', чтобы получить идеи на основе ваших продуктов."
    
    private var products:[Product]
    
    private let gigaChatAPIService:GigaChatAPIService
    
    init(_products: [Product],_gigaChatAPIService:GigaChatAPIService)
    {
        self.products = _products
        self.gigaChatAPIService = _gigaChatAPIService
    }
    
    func fetchRecipe()
    {
        guard isLoaded == false else {return}
        
        isLoaded = true
        recipeText = "🧠 GigaChat думает..."
        
        Task {
            do {
                let recipe = try await gigaChatAPIService.generateRecipe(with: products)
                
                await MainActor.run {
                    self.recipeText = recipe
                    self.isLoaded = false
                }
            } catch {
                await MainActor.run {
                    self.recipeText = "Error: \(error.localizedDescription)"
                    self.isLoaded = false
                }
            }
        }
    }
}
