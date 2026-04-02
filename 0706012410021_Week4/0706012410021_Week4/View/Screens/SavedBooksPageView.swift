//
//  SavedBooksPageView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct SavedBooksPageView: View {
   
    @Binding var savedBooks: [BookModel]
   
    var body: some View {
        Group {
            if savedBooks.isEmpty {
                VStack(spacing: 12) {
                    Spacer()
                   
                    Image(systemName: "bookmark")
                        .font(.system(size: 50))
                        .foregroundStyle(.gray.opacity(0.5))
                   
                    Text("Your saved list is empty")
                        .font(.system(size: 15))
                        .foregroundStyle(.gray)
                   
                    Spacer()
                }
                .frame(maxWidth: .infinity)
               
            } else {
                List {
                    ForEach(savedBooks) { book in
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
                                        .lineLimit(1)
                                   
                                    Text(book.author)
                                        .font(.system(size: 13))
                                        .foregroundStyle(.gray)
                                }
                               
                                Spacer()
                               
                                Button {
                                    savedBooks.removeAll { $0.id == book.id }
                                } label: {
                                    Image(systemName: "trash")
                                        .foregroundStyle(.red)
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Saved")
    }
}

#Preview {
    NavigationStack {
        SavedBooksPageView(savedBooks: .constant(BookModel.dummyData))
    }
}
