//
//  BookDetailsPageView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct BookDetailsPageView: View {
   
    var book: BookModel
    @Binding var savedBooks: [BookModel]
   
    var isSaved: Bool {
        savedBooks.contains { $0.id == book.id }
    }
   
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
               
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.gray.opacity(0.15))
                        .frame(width: 200, height: 250)
                   
                    Image(systemName: book.cover)
                        .font(.system(size: 80))
                        .foregroundStyle(.gray)
                }
                .padding(.top)
               
                VStack(spacing: 6) {
                    Text(book.title)
                        .font(.system(size: 22, weight: .bold))
                        .multilineTextAlignment(.center)
                   
                    Text(book.author)
                        .font(.system(size: 15))
                        .foregroundStyle(.gray)
                   
                    HStack(spacing: 4) {
                        Image(systemName: "doc.text")
                            .font(.system(size: 12))
                            .foregroundStyle(.gray)
                        Text("\(book.pages) pages")
                            .font(.system(size: 13))
                            .foregroundStyle(.gray)
                    }
                }
               
                Button {
                    if isSaved {
                        savedBooks.removeAll { $0.id == book.id }
                    } else {
                        savedBooks.append(book)
                    }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                        Text(isSaved ? "Saved" : "Save")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isSaved ? Color.gray : Color.black)
                    .foregroundStyle(.white)
                    .cornerRadius(12)
                    .padding(.horizontal, 30)
                }
               
                VStack(alignment: .leading, spacing: 8) {
                    Text("Synopsis")
                        .font(.system(size: 16, weight: .semibold))
                   
                    Text(book.description)
                        .font(.system(size: 14))
                        .foregroundStyle(.gray)
                        .lineSpacing(4)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 30)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        BookDetailsPageView(book: BookModel.dummyData[0], savedBooks: .constant([]))
    }
}
