//
//  AuthViewModel.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/8/25.
//

import Foundation



class AuthViewModel:ObservableObject
{
    private let UsersKey = "RegisteredUsersKey"
    private let keychainSercive:KeychainService = KeychainService()
    
    @Published var currentUser:LoginData?
    
    @Published var login:String = ""
    @Published var password:String = ""
    
    @Published var users:[LoginData] = []
    
    @Published var loginError:Bool = false
    @Published var singUpErrorAlreadyExist:Bool = false
    
    init()
    {
        loadUsers()
        
        checkCurrentUser()
    }
    
    func checkCurrentUser()
    {
        self.currentUser = users.first(where: {$0.isLoggedIn})
    }
    
    
    func saveUsers()
    {
        do{
            let encoder = try JSONEncoder().encode(users)
            keychainSercive.save(key: UsersKey, data: encoder)
        }
        catch {
            print("users saving errror")
        }
    }
    
    
    func loadUsers()
    {
        if let usersData = keychainSercive.load(key: UsersKey){
            do{
                let decoded = try JSONDecoder().decode([LoginData].self, from: usersData)
                
                self.users = decoded
            } catch
            {
                print("error while loading users")
            }
        }
    }
    
    func signUp() -> Bool
    {
        guard !users.contains(where: {$0.login == login}) else {
            print("already exist")
            return false
        }
        
        let newUser:LoginData = LoginData(login: login, password: password,isLoggedIn: true)
        
        users.append(newUser)
        saveUsers()
        
        self.login = ""
        self.password = ""
        
        self.currentUser = newUser
        
        print("WHEN signUp: ",users)
        return true
    }
    
    func loginUser() -> Bool
    {
        if let userIndex = users.firstIndex(where: {$0.login == login && $0.password == password}){
            
            for i in users.indices {
                users[i].isLoggedIn = false
            }
            
            self.users[userIndex].isLoggedIn = true
            let loggedUser = self.users[userIndex]
            
            saveUsers()
            
            self.currentUser = loggedUser
            self.login = ""
            self.password = ""
            
            print("WHEN logIn: ",users)
            return true
        } else
        {
            return false
        }
    }
    
    func logout()
    {
        if let userIndex = users.firstIndex(where: { $0.isLoggedIn }) {
            self.users[userIndex].isLoggedIn = false
            saveUsers()
            self.currentUser = nil
        }
    }

    
}
