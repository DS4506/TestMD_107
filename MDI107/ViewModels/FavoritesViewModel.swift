//
//  FavoritesViewModel.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import Foundation
import SwiftData

@MainActor
class FavoritesViewModel: ObservableObject {
    // These will be bound to the UI
    @Published var isShowingFiltersSheet = false
    @Published var selectedGenre: Genre?
    @Published var selectedStatus: ReadingStatus?
    
    // The ViewModel holds the master list of all books
    private let allBooks: [Book]
    
    // This is the core logic, now encapsulated in the ViewModel
    var favoriteBooks: [Book] {
        // We can reuse the existing global filter function
        filterFavoriteBooks(
            books: allBooks,
            selectedGenre: selectedGenre,
            selectedStatus: selectedStatus
        )
    }
    
    init(books: [Book]) {
        self.allBooks = books
    }
}
