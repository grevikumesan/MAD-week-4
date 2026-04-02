//
//  BookModel.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import Foundation

struct BookModel: Identifiable {
    let id: UUID = UUID()
    let title: String
    let author: String
    let cover: String
    let description: String
    let pages: Int
}

extension BookModel {
    static let dummyData: [BookModel] = [
        BookModel(title: "The Swift Programming Lan...", author: "Apple", cover: "swift", description: "The official guide to Swift. A must-read for iOS developers.", pages: 1000),
        BookModel(title: "Design Patterns", author: "Gang of Four", cover: "paintbrush.fill", description: "Classic software design patterns explained.", pages: 395),
        BookModel(title: "Clean Code", author: "Robert C. Martin", cover: "doc.text.fill", description: "A handbook of agile software craftsmanship.", pages: 431)
    ]
   
    static let allBooks: [BookModel] = [
        BookModel(title: "The Swift Programming Language", author: "Apple", cover: "swift", description: "The official guide to Swift. A must-read for iOS developers.", pages: 1000),
        BookModel(title: "1984", author: "George Orwell", cover: "eye.fill", description: "A dystopian novel about a totalitarian society.", pages: 328),
        BookModel(title: "To Kill a Mockingbird", author: "Harper Lee", cover: "arrow.left.and.right", description: "A novel about racial injustice and loss of innocence.", pages: 281),
        BookModel(title: "The Great Gatsby", author: "F. Scott Fitzgerald", cover: "staroflife.fill", description: "A story of wealth, love, and the American Dream.", pages: 180),
        BookModel(title: "Clean Code", author: "Robert C. Martin", cover: "doc.text.fill", description: "A handbook of agile software craftsmanship.", pages: 431),
        BookModel(title: "Design Patterns", author: "Gang of Four", cover: "paintbrush.fill", description: "Classic software design patterns explained.", pages: 395)
    ]
}
