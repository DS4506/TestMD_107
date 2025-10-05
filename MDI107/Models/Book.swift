//
//  Book 2.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/25/25.
//

import Foundation
import SwiftData

@Model
public class Book {
    var title: String
    // Add author to book
    var author: Author?
    @Attribute(.externalStorage) var cover: Data?
    var desc: String;
    var rating: Int; // 1-5 stars with half stars being 0.5
    var review: String
    var status: ReadingStatus;
    var genre: Genre?;
    var isFavorite: Bool;
    
    init(title: String, author:Author? ,cover: Data?, description:String, rating: Int=0, review: String="", status: ReadingStatus = .planToRead, genre: Genre = .classic, isFavorite: Bool = false) {
        
        self.title = title
        self.author = author
        self.cover = cover
        self.desc = description
        self.rating = rating
        self.review = review
        self.status = status;
        self.genre = genre;
        self.isFavorite = isFavorite;
    }
}
