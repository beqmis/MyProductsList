////
////  ProductListView.swift
////  MyProductsList
////
////  Created by Яков Демиденко on 11/20/25.
////
//
//import SwiftUI
//
//struct ProductListView: View {
//    
//    @ObservedObject var viewModel = ProductViewModel()
//    
//    let columns = [
//        GridItem(.flexible()),
//        GridItem(.flexible())
//    ]
//    
//    let rows = [
//        GridItem(.flexible())
//    ]
//    
//    var body: some View {
//        NavigationStack{
//            basicproductsScrollView
//            
//            withImageProductsScrollView
//            
//            
//            .toolbar
//            {
//                ToolbarItem(placement: .navigationBarLeading) {
//                    cartButton
//                    
//                }
//                ToolbarItem(placement: .navigationBarTrailing)
//                {
//                    profileButton
//                }
//            }
//            
//        }
//    }
//    
//    var profileButton:some View {
//        Button()
//        {
//            print("open Profile")
//        } label: {
//            Image(systemName: "person.crop.circle.fill")
//        }
//        .scenePadding(.bottom)
//        .font(.system(size: 35))
//        .foregroundColor(Color.black)
//    }
//    var cartButton:some View {
//        Button()
//        {
//            print("open cart")
//        } label: {
//            Image(systemName: "cart.circle")
//        }
//        .scenePadding(.bottom)
//        .font(.system(size: 35))
//        .foregroundColor(Color.black)
//    }
//    
//    var basicproductsScrollView:some View {
//        ScrollView {
//            LazyVGrid(columns: columns,spacing: 25) {
//                ForEach(viewModel.basicProducts) { current_product in
//                    NavigationLink(value: current_product) {
//                        
//                        ProductCellType1View(product: current_product)
//                        
//                        
//                    }
//                }
//            }
//            .foregroundColor(.black)
//        }
//        .padding(10)
//        .navigationTitle("Каталог Продуктов")
//        
//        .navigationDestination(for: Product.self) { productObject in
//            ProductDetailsView(product: productObject)
//        }
//    }
//    
//    var withImageProductsScrollView:some View {
//        ScrollView(.horizontal){
//            LazyHGrid(rows: rows)
//            {
//                ForEach(viewModel.basicProducts) { current_product in
//                    NavigationLink(value:current_product)
//                    {
//                        ProductCellType2View(product: current_product)
//                    }
//                }
//                
//            }
//        }
//        .frame(height: 210)
//        .padding(.leading, 12)
//        .padding(.trailing, 12)
//        .cornerRadius(10)
//        
//    }
//    
//}
//
//#Preview {
//    ProductListView()
//}
