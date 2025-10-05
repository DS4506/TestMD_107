//
//  BookListViewModel.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import Foundation
import SwiftData

// The ViewModel is an ObservableObject that holds all the state and logic.
// By marking the whole class, we ensure all its properties and methods
// can safely update the UI.
@MainActor
class BookListViewModel: ObservableObject {
    // MARK: - Published Properties
    // These properties will trigger UI updates in the view when they change.
    @Published var isShowingAddBookSheet = false
    @Published var isShowingFiltersSheet = false
    @Published var selectedGenre: Genre?
    @Published var selectedStatus: ReadingStatus?
    
    // MARK: - Private Properties
    // The ViewModel holds the original, unfiltered list of books.
    private let allBooks: [Book]
        // MARK: - Computed Properties
    // The filtering logic now lives inside the ViewModel.
    var filteredBooks: [Book] {
        // If no filters are selected, return all books.
        if selectedGenre == nil && selectedStatus == nil {
            print("filteredBooks: allBooks")
            print(allBooks.count)
            return allBooks
        }
        
        // Otherwise, apply the active filters.
        print("applying filters")
        return allBooks.filter { book in
            let genreMatch = (selectedGenre == nil || book.genre == selectedGenre)
            let statusMatch = (selectedStatus == nil || book.status == selectedStatus)
            return genreMatch && statusMatch
        }
    }
    
    // MARK: - Initializer
    // The ViewModel is initialized with the data it needs to manage.
    init(books: [Book]) {
        self.allBooks = books
        let _ = self.allBooks.forEach { print("Boolist VM book:\($0.title)") }
    }
}
