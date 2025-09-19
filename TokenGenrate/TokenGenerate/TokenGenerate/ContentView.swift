//
//  ContentView.swift
//  TokenGenerate
//
//  Created by Payal  More on 19/09/25.
//

import SwiftUI

struct LoginView: View {
    @State private var username = ""
    @State private var password = ""
    @State private var message = ""
    @State private var isLoggedIn = false
    
    var body: some View {
        if isLoggedIn {
            HomeView()
        } else {
            VStack(spacing: 20) {
                TextField("Username", text: $username)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                Button("Login") {
                    APIService.shared.login(username: username, password: password) { success in
                        if success {
                            isLoggedIn = true
                        } else {
                            message = "Invalid credentials"
                        }
                    }
                }
                .padding()
                
                Text(message)
                    .foregroundColor(.red)
            }
            .padding()
        }
    }
}


#Preview {
    LoginView()
}


struct HomeView: View {
    
    var body: some View {
        VStack{
            Text("Welcome to SwiftUI!")
                .font(.headline)
            Text("You are logged in")
                .font(.subheadline)
            
        }
    }
    
}
