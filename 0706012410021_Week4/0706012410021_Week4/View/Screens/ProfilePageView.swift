//
//  ProfilePageView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct ProfilePageView: View {
   
    @State private var isSignedOut: Bool = false
   
    var body: some View {
        VStack(spacing: 12) {
           
            ZStack {
                Circle()
                    .fill(.gray.opacity(0.15))
                    .frame(width: 80, height: 80)
               
                Image(systemName: "person")
                    .font(.system(size: 35))
                    .foregroundStyle(.gray)
            }
            .padding(.top, 20)
           
            VStack(spacing: 4) {
                Text("John Doe")
                    .font(.system(size: 18, weight: .semibold))
               
                Text("john.doe@example.com")
                    .font(.system(size: 14))
                    .foregroundStyle(.gray)
               
                Text("Avid reader, tech enthusiast, and minimalist.")
                    .font(.system(size: 13))
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.top, 4)
                    .padding(.horizontal, 40)
            }
           
            Spacer()
           
            Button {
                isSignedOut = true
            } label: {
                Text("Sign Out")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(.red)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.red.opacity(0.1))
                    .cornerRadius(12)
                    .padding(.horizontal, 30)
            }
            .navigationDestination(isPresented: $isSignedOut) {
                LoginView()
                    .navigationBarBackButtonHidden(true)
            }
           
            Spacer()
        }
        .navigationTitle("Profile")
    }
}

#Preview {
    NavigationStack {
        ProfileView()
    }
}
