//
//  Book.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//

import Foundation
import SwiftData

public struct OldBook: Identifiable {
    public let id = UUID()
    var title: String
    var author: String
//    var image: String;
    var imageId: PersistentIdentifier?;
    var description: String = "";
    var rating: Int = 0; // 1-5 stars with half stars being 0.5
    var review: String = "";
    var status: ReadingStatus = .planToRead;
    var genre: Genre;
    var isFavorite: Bool = false;
}

