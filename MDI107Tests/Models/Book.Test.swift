//
//  Book.Test.swift
//  MDI107
//
//  Created by Willie Earl on 10/4/25.
//
import Testing
@testable import MDI107


@Test("PeristentBook initializer should assign properties correctly")
func testBookInitialization() {
    // Arrange
    let title = "Test Title"
    let status = ReadingStatus.finished
    let isFavorite = true
    
    
    // Act
    let book = Book(
        title: title,
        author: nil,
        cover: nil,
        description: "",
        status: status,
        isFavorite: isFavorite,
    )
    
    //Assert
    #expect(book.title == title)
    #expect(book.status == status)
    #expect(book.isFavorite == isFavorite)
}
