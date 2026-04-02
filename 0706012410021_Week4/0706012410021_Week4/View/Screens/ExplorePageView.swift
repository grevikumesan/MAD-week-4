//
//  ExplorePageView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct ExplorePageView: View {
   
    @Binding var savedBooks: [BookModel]
    @State private var searchText: String = ""
   
    let allBooks: [BookModel] = BookModel.allBooks
   
    var filteredBooks: [BookModel] {
        if searchText.isEmpty {
            return allBooks
        }
        return allBooks.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.author.localizedCaseInsensitiveContains(searchText)
        }
    }
   
    var body: some View {
        List(filteredBooks) { book in
            NavigationLink(destination: BookDetailsPageView(book: book)) {
                HStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.gray.opacity(0.15))
                            .frame(width: 45, height: 45)
                       
                        Image(systemName: book.cover)
                            .font(.system(size: 20))
                            .foregroundStyle(.gray)
                    }
                   
                    VStack(alignment: .leading, spacing: 3) {
                        Text(book.title)
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(.black)
                       
                        Text(book.author)
                            .font(.system(size: 13))
                            .foregroundStyle(.gray)
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .listStyle(.plain)
        .navigationTitle("Explore")
        .searchable(text: $searchText, prompt: "Search titles or authors")
    }
}

#Preview {
    NavigationStack {
        ExplorePageView(savedBooks: .constant([]))
    }
}
