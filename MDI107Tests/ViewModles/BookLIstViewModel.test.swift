//
//  BookLIstViewModel.test.swift
//  MDI107
//
//  Created by Willie Earl on 10/4/25.
//

import Testing
@testable import MDI107

@MainActor @Test("ViewModel should filter books by status")
func testFilterBooksByStatus() {
    // Arrange
        let books = [
            Book(title: "Reading Book", author: Author(name:"A"), cover: nil, description: "", status: .reading),
            Book(title: "Finished Book", author: Author(name:"B"), cover: nil, description: "", status: .finished)
        ]
        
            // Act
            let viewModel = BookListViewModel(books: books)
            viewModel.selectedStatus = .reading
        
        // Assert
        #expect(viewModel.filteredBooks.count == 1)
        #expect(viewModel.filteredBooks.first?.title == "Reading Book")
}
