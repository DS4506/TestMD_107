//
//  Author.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import Foundation
import SwiftData

@Model
public class Author {
    @Attribute(.unique) var name: String
    var bio: String?
    @Attribute(.externalStorage) var photo: Data?
    
    // This establishes the one-to-many relationship.
    // The 'books' array will automatically be populated by SwiftData.
    @Relationship(inverse: \Book.author)
    var books: [Book] = []
    
    init(name: String, bio: String? = nil, photo: Data? = nil) {
        self.name = name
        self.bio = bio
        self.photo = photo
    }
}
