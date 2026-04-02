//
//  LoginView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct LoginView: View {
    
    @State private var userName: String = ""
    @State private var password: String = ""
    @State private var isSignIn: Bool = false
    @State private var isSignUp: Bool = false
    
    var body: some View {
        VStack() {
            Image(systemName: "book.pages")
                .font(.system(size: 50))
                .padding(.bottom, 5)
            
            Text("BookApp")
                .font(.system(size: 25,  weight: .bold))
                .padding(.bottom, 25)
            
            TextFieldComponents(placeholder: "Username", text: $userName)
            
            SecureFieldComponents(placeholder: "Password", text: $password)
            
            ButtonComponents(title: "Sign In") {
                isSignIn = true
            }.navigationDestination(isPresented: $isSignIn) {
                MainTabView()
            }
        }
        .padding(.top, 150)
        
        Spacer()
        
        HStack {
            Text("Don't have an account?")
                .font(.system(size: 15, weight: .light))
            
            Button {isSignUp = true} label: {
                Text("Sign Up")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(Color.black)
            }.navigationDestination(isPresented: $isSignUp) {
                RegisterView()
            }
        }.padding()
    }
}

#Preview {
    NavigationStack{
        LoginView()
    }
}
