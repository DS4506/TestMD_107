//
//  FavoritesView.UITest.swift
//  MDI107
//
//  Created by Willie Earl on 10/4/25.
//

import XCTest

final class FavoritesViewTests: XCTestCase {
    
    func testTogglingFavoriteAddsBookToFavoritesList() throws {
        let app = XCUIApplication()
        app.launch()
        
        // Create a new book
                let addButton = app.buttons["Add new book"]
                XCTAssertTrue(addButton.exists, "The Add button should be on the Book List View.")
                addButton.tap()
                
                
                let titleTextField = app.textFields["Title"]
                XCTAssertTrue(titleTextField.waitForExistence(timeout: 2), "The title text field should appear on the Edit screen.")
                
                titleTextField.tap()
                titleTextField.tap(withNumberOfTaps: 3, numberOfTouches: 1)
                let title = "Test title"
                titleTextField.typeText(title)
                
                let saveButton = app.buttons["Save"]
                XCTAssertTrue(saveButton.isEnabled, "The Save button should be enabled after editing.")
                saveButton.tap()
                
                let booklist = app.collectionViews.firstMatch
                //otherElements["bookList"]
                XCTAssertTrue(booklist.waitForExistence(timeout: 2), "The booklist should be present.")
        let firstBook = booklist.cells.firstMatch
                firstBook.tap()
                let favoriteButton = app.buttons["favoriteButton"] // Assumes you added .accessibilityIdentifier("favoriteButton")
                favoriteButton.tap()
                
                let bookTitle = app.scrollViews.staticTexts.firstMatch.label
                
                app.navigationBars.buttons.element(boundBy: 0).tap() // Back button
                app.tabBars.buttons["Favorites"].tap()
                //
                //        // Assert that the book now appears in the favorites grid
                print(app.scrollViews.staticTexts)
                XCTAssertTrue(app.scrollViews.staticTexts[bookTitle].exists)
                // The Lord of the Rings: The Fellowship of The Ring
            }
        }
        
