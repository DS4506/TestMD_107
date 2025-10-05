//
//  AddEditView.UITest.swift
//  MDI107
//
//  Created by Willie Earl on 10/4/25.
//

import XCTest

final class EditBookFlowTests: XCTestCase {
    let app = XCUIApplication()
    
    //Runs before each test (to prepare eveything)
    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launchArguments = ["enable-testing"]
        app.launch()
        addBook(app:app)
    }
    
    //Runs after each test (for cleanup)
    override func tearDownWithError() throws {
        
    }
    
    func testAddNewbook() throws {
        
        XCTAssertTrue(app.staticTexts["bookTitle"].waitForExistence(timeout: 2), "This failed to add a new book\n We were looking for a book with the title \"\("bookTitle")\" but did not find one.")
        
    }
    
    // This test assumes the app starts with at least one book already populated.
    func testEditingBookUpdatesTitleAndReview() throws {
        
        let booklist = app.collectionViews["bookList"]
        XCTAssert(booklist.exists)
        
        //this doesn't exists yet
        
        // Now that the list exists, we can safely query for its first cell.
        let firstBookCell = booklist.cells.firstMatch
        
        // Keep the original title to verify it changes later
        let originalTitle = firstBookCell.staticTexts.firstMatch.label
        firstBookCell.tap()
        
        // Tap the "Edit" button using its accessibility identifier
        let editButton = app.buttons["Edit"]
        XCTAssertTrue(editButton.exists, "The Edit button should be on the Detail View.")
        editButton.tap()
        
        // Define the new title and review text
        let updatedTitle = "EDITED: \(originalTitle)"
        let updatedReview = "This is an updated review written by a UI test at \(Date().description)."
        
        // Find the title text field, clear it, and type the new title
        let titleTextField = app.textFields["Title"]
        XCTAssertTrue(titleTextField.waitForExistence(timeout: 2), "The title text field should appear on the Edit screen.")
        
        // Tap and clear the existing text
        // A common trick to clear a text field is to select all and type the new text
        // We get the current value, create a string of delete characters, and type that.
        titleTextField.tap()
        titleTextField.tap(withNumberOfTaps: 3, numberOfTouches: 1)
        titleTextField.typeText(updatedTitle)
        
        // Tap the "Save" button
                let saveButton = app.buttons["Save"]
                XCTAssertTrue(saveButton.isEnabled, "The Save button should be enabled after editing.")
                saveButton.tap()
                
                // The sheet should close, returning to the DetailView.
                // Verify that the new title and review are now displayed on the DetailView.
                XCTAssertTrue(app.staticTexts[updatedTitle].waitForExistence(timeout: 2), "The updated title should be visible on the detail screen.")
                XCTAssertTrue(app.staticTexts[updatedReview].exists, "The updated review should be visible on the detail screen.")
                
                // Navigate back to the main book list
                app.navigationBars.buttons.firstMatch.tap()
                
                // Verify the book list now shows the updated title
                // We query inside our identified list for stability.
                XCTAssertTrue(booklist.staticTexts[updatedTitle].exists, "The book list should show the updated title.")
            }
        }
