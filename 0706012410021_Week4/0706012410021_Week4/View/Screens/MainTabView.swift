//
//  MainTabView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct MainTabView: View {
   
    @State private var savedBooks: [BookModel] = []  
   
    var body: some View {
        TabView {
            NavigationStack {
                HomeView(savedBooks: $savedBooks)
            }
            .tabItem { Label("Home", systemImage: "house.fill") }
           
            NavigationStack {
                ExplorePageView(savedBooks: $savedBooks)
            }
            .tabItem { Label("Explore", systemImage: "magnifyingglass") }
           
            NavigationStack {
                SavedBooksPageView(savedBooks: $savedBooks)
            }
            .tabItem { Label("Saved", systemImage: "bookmark.fill") }
           
            NavigationStack {
                ProfilePageView()
            }
            .tabItem { Label("Profile", systemImage: "person.fill") }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    MainTabView()
}
