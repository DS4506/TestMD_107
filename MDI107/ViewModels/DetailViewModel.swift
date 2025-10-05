//
//  DetailViewModel.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//


import SwiftUI
import SwiftData

@MainActor
class DetailViewModel: ObservableObject {
    
    // Published properties: The view will observe this book object for changes.
    @Published var book: Book
    @Published var showingEditSheet = false
    
    // Private Properties: The ViewModel needs the model context to save any changes.
    private let modelContext: ModelContext
    
    // Computed Properties: The logic to convert image data now lives here.
    var bookImage: UIImage? {
        guard let imageData = book.cover else { return nil }
        return UIImage(data: imageData)
    }
    
    // Initializaer
    init(book: Book, modelContext: ModelContext) {
        self.book = book
        self.modelContext = modelContext
    }
    
    
    // Methods: This function encapsulates the logic for favoriting a book.
    func toggleFavorite() {
        book.isFavorite.toggle()
        do {
            try modelContext.save()
        } catch {
            // In a real app, you would handle this error, perhaps by showing an alert.
            print("Failed to save favorite status: \(error)")
        }
    }
}
