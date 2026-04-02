//
//  HomeView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct HomeView: View {
   
    @Binding var savedBooks: [BookModel]
   
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
               
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome back, User")
                        .font(.system(size: 13, weight: .light))
                        .foregroundStyle(.gray)
                   
                    Text("Your Library")
                        .font(.system(size: 28, weight: .bold))
                }
                .padding(.horizontal)
                .padding(.top)
               
                if savedBooks.isEmpty {
                    EmptyLibraryView(savedBooks: $savedBooks)
                } else {
                    SavedBooksPreviewView(books: savedBooks)
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct EmptyLibraryView: View {
    
    @Binding var savedBooks: [BookModel]

    var body: some View {
        VStack(spacing: 16) {
            Spacer(minLength: 80)
           
            Image(systemName: "bookmark.slash")
                .font(.system(size: 50))
                .foregroundStyle(.gray.opacity(0.5))
           
            Text("No books saved yet.")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(.gray)
           
            NavigationLink(destination: ExplorePageView(savedBooks: $savedBooks)) {
                Text("Discover Books")
                    .font(.system(size: 14, weight: .medium))
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(.gray.opacity(0.15))
                    .cornerRadius(20)
                    .foregroundStyle(.black)
            }
           
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
}

struct SavedBooksPreviewView: View {
   
    var books: [BookModel]
   
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
           
            HStack {
                Text("Recently Saved")
                    .font(.system(size: 16, weight: .semibold))
                Spacer()
                Text("\(books.count) Books")
                    .font(.system(size: 13))
                    .foregroundStyle(.gray)
            }
            .padding(.horizontal)
           
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 12) {
                    ForEach(books) { book in
                        NavigationLink(destination: BookDetailsPageView(book: book, savedBooks: $savedBooks)) {
                            BookCardView(book: book)
                        }
                    }
                }
                .padding(.horizontal)
            }
           
            NavigationLink(destination: SavedBooksPageView()) {
                Text("View All Saved")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.gray.opacity(0.1))
                    .cornerRadius(12)
                    .foregroundStyle(.black)
                    .font(.system(size: 15, weight: .medium))
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    NavigationStack {
        HomeView(savedBooks: .constant(BookModel.dummyData))
    }
}
