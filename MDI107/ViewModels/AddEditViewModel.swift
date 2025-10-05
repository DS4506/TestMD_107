//
//  AddEditViewModel.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import SwiftUI
import SwiftData

@MainActor
class AddEditViewModel: ObservableObject {
    // Published Properties for Form Fields
    @Published var title: String = ""
    @Published var author: Author? = nil
    @Published var status: ReadingStatus = .planToRead
    @Published var desc: String = ""
    @Published var rating: Int = 0
    @Published var review: String = ""
    @Published var genre: Genre = .classic
    @Published var cover: UIImage? = nil
    
    // Private properties
    private var bookToEdit: Book?
    private let modelContext: ModelContext
    
    // Computed properties
    var navigationTitle: String {
        bookToEdit == nil ? "Add Book" : "Edit Book"
    }
    
    var isSaveDisabled: Bool {
        title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    // var addEditview = AddEditViewModel(book:nil, modelContext:modelContext) <this is an instance
    
    init(book: Book?, modelContext: ModelContext) {
        self.bookToEdit = book
        self.modelContext = modelContext
        
        // If a book is passed in, populate the form fields from its data
        if let book {
            title = book.title
            author = book.author
            status = book.status
            desc = book.desc
            rating = book.rating
            review = book.review
            genre = book.genre ?? .classic
            if let coverData = book.cover {
                cover = UIImage(data: coverData)
            }
        }
    }
    
    // Intent Methods
    func save() {
        // Use the existing book or create a new one
        let book = bookToEdit ?? Book(title: "", author: nil, cover: nil, description: "")
        
        // Update its properties from the form fields
        book.title = title
        book.author = author
        book.status = status
        book.desc = desc
        book.rating = rating
        book.review = review
        book.genre = genre
        if let coverImage = cover {
            book.cover = coverImage.jpegData(compressionQuality: 0.8)
        }
        
        // If it's a new book, insert it into the context
        if bookToEdit == nil {
            modelContext.insert(book)
        }
        
        // Try to save the changes
        do {
            try modelContext.save()
        } catch {
            print("Failed to save book: \(error)")
        }
    }
}
