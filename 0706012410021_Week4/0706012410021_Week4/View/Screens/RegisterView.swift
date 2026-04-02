//
//  RegisterView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct RegisterView: View {
   
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isRegistered: Bool = false
   
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
            Image(systemName: "book.pages")
                .font(.system(size: 50))
                .padding(.bottom, 5)
           
            Text("BookApp")
                .font(.system(size: 25, weight: .bold))
                .padding(.bottom, 25)
           
            TextFieldComponents(placeholder: "Full Name", text: $fullName)
            TextFieldComponents(placeholder: "Email", text: $email)
            SecureFieldComponents(placeholder: "Password", text: $password)
           
            ButtonComponents(title: "Register") {
                isRegistered = true
            }
            .navigationDestination(isPresented: $isRegistered) {
                MainTabView()
            }
        }
        .padding(.top, 150)
       
        Spacer()
       
        HStack {
            Text("Already have an account?")
                .font(.system(size: 15, weight: .light))
           
            Button {
                dismiss()
            } label: {
                Text("Sign In")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(Color.black)
            }
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        RegisterView()
    }
}


#Preview {
    RegisterView()
}
