//
//  ProfileView.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/9/25.
//

import Foundation
import SwiftUI
import PhotosUI



struct ProfileView:View
{
    
    @StateObject var profileViewModel:ProfileViewModel
    @Environment(\.dismiss) var dismiss
    @Environment(\.colorScheme) var colorScheme
    
    @State var isEditing:Bool = false
    @State var themeChange:Bool = false
    
    @AppStorage("userTheme") private var userTheme: Theme = .light
    
    
    var body: some View
    {
        ZStack
        {
            Color.clear
                .edgesIgnoringSafeArea(.all)
                .background(.background)
            
            VStack
            {
                ZStack{
                    if isEditing {
                        Color.orange
                    } else {
                        Color(red: 56 / 255.0, green: 142 / 255.0, blue: 60 / 255.0)
                    }
                    
                    profilePhoto
                    
                    cornerButtonsStack
                    
                    nickname
                    
                }
                .frame(height: 270)
                
                optionsScrollView
            }
            .edgesIgnoringSafeArea(.all)
        }
        .preferredColorScheme(userTheme.colorScheme)
    }
    
    
    var profilePhoto:some View
    {
        ZStack
        {
            if let image = profileViewModel.profileImage
            {
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 150, height: 150)
                    .clipShape(Circle())
            }
            else
            {
                Image(systemName: "person.circle")
                    .resizable()
                    .font(.system(size: 30))
                    .frame(width: 150,height: 150)
            }
            
            PhotosPicker(selection: $profileViewModel.imageSelection, matching: .images)
            {
                Color.clear
                    .frame(width: 150,height: 150)
            }
            .frame(width: 150,height: 150)
        }
    }
    
    var cornerButtonsStack:some View
    {
        VStack {
            HStack {
                
                editButton
                Spacer()
                outButton
            }
            Spacer()
        }
        .padding(.top, 120)
    }
    
    var outButton:some View
    {
        Button("Out")
        {
            profileViewModel.logout()
            print("out tapped")
            dismiss()
        }
        .font(.system(size: 30))
        .buttonStyle(.plain)
        .padding(.trailing, 20)
        .padding(.leading, 20)
        .background(.primary.opacity(0.15), in: .capsule)
        .padding(.trailing, 10)
    }
    
    var editButton:some View
    {
        Button(isEditing ? "Done" : "Edit")
        {
            print("edit tapped",isEditing)
            withAnimation(.spring)
            {
                if isEditing {
                    profileViewModel.saveName()
                }
                isEditing.toggle()
            }
        }
        .font(.system(size: 30))
        .buttonStyle(.plain)
        .padding(.leading, 20)
        .padding(.trailing, 20)
        .background(.primary.opacity(0.15), in: .capsule)
        .padding(.leading, 10)
    }
    
    var nickname:some View{
        VStack{
            Spacer()
            if isEditing {
                TextField("Enter name",text: $profileViewModel.name)
                    .multilineTextAlignment(.center)
                    .font(.system(size: 25, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
                    .padding(.bottom, 10)
            }
            else
            {
                Text(profileViewModel.name)
                    .padding(.bottom, 10)
                    .font(.system(size: 25,weight: .heavy,design: .rounded))
            }
        }
        
    }
    
    var optionsScrollView:some View
    {
        ScrollView
        {
            LazyVStack
            {
                ZStack{
                    
                    Color.primary
                        .opacity(userTheme.colorScheme == .dark ? 0.2 : 0.1)
                        .cornerRadius(10)
                    
                    Text("Выбрать Тему")
                        .padding()
                        .font(.system(size: 20, weight: .bold))
                    
                        .foregroundStyle(.primary)
                        .onTapGesture {
                            themeChange.toggle()
                        }
                        .sheet(isPresented: $themeChange, content: {
                            ThemeChangerView(scheme: colorScheme)
                                .presentationDetents([.height(410)])
                                .preferredColorScheme(userTheme.colorScheme)
                        })
                    
                }
                .frame(width: 350, height: 50)
                .padding(.top, 10)
            }
        }
    }
}
