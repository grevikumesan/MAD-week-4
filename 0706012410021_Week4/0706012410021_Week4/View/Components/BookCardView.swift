//
//  BookCardView.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct BookCardView: View {
   
    var book: BookModel
   
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
           
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(.gray.opacity(0.15))
                    .frame(width: 120, height: 150)
               
                Image(systemName: book.cover)
                    .font(.system(size: 40))
                    .foregroundStyle(.gray)
            }
           
            VStack(alignment: .leading, spacing: 2) {
                Text(book.title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.black)
                    .lineLimit(2)
                    .frame(width: 120, alignment: .leading)
               
                Text(book.author)
                    .font(.system(size: 11))
                    .foregroundStyle(.gray)
            }.frame(width: 120, alignment: .leading)
        }
    }
}

#Preview {
    BookCardView(book: BookModel.dummyData[0])
        .padding()
}
