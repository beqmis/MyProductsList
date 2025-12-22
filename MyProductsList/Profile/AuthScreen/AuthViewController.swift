//
//  AuthViewController.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/8/25.
//

import Foundation
import SwiftUI

struct AuthViewController:View {
    
    @StateObject var viewModel:AuthViewModel
    
    var onAuthSuccess: () -> Void
    
    @Environment(\.dismiss) var dissmiss
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading){
                
                Text("Login")
                
                TextField("login example", text: $viewModel.login)
                
                Text("Password")
                
                TextField("your password", text: $viewModel.password)
                
                VStack(alignment: .center,spacing: 10)
                {

                    loginButton
                    
                    singUpButton
                }
                .frame(maxWidth: .infinity)
                .padding(.trailing, 20)
                .padding(.top, 15)
            }
            .padding(.leading, 20)
            .font(.system(size: 30, weight: .bold, design: .default))
            
        }
    }
    
    var singUpButton:some View {
        Button("Sign Up")
        {
            let success = viewModel.signUp()
            if success {
                //self.dissmiss()
                onAuthSuccess()
            } else {
                viewModel.singUpErrorAlreadyExist = true
            }
        }
        .alert("Sign Up Error",isPresented: $viewModel.singUpErrorAlreadyExist) {
            
        } message: {
            Text("User with such login already exist")
        }
        
        .buttonStyle(.plain)
        .padding(.vertical, 15)
        .frame(maxWidth: .infinity)
        .border(Color.black,width: 5)
        .background(Color.blue.opacity(0.5))
    }
    
    var loginButton: some View
    {
        Button("Login")
        {
            let success = viewModel.loginUser()
            if success{
                //self.dissmiss()
                onAuthSuccess()
            }
            else {
                viewModel.loginError = true
                print("NOLOGIN")
            }
        }
        .alert("Login Error", isPresented: $viewModel.loginError) {
            
        } message: {
            Text("wrong login or password")
        }
        
        .buttonStyle(.plain)
        .padding(.vertical, 15)
        .frame(maxWidth: .infinity)
        .border(Color.black,width: 5)
        .background(Color.green.opacity(0.5))
    }
}

#Preview
{
    AuthViewController(viewModel: AuthViewModel(), onAuthSuccess: {return})
}
