//
//  AddBook.swift
//  MDI107
//
//  Created by Willie Earl on 10/4/25.
//

import XCTest

func addBook (app: XCUIApplication) {
    app.buttons["Add new book"].tap()
    
    let bookTitle = "Title of the book5"
    let titleTextField = app/*@START_MENU_TOKEN@*/.textFields["Title"]/*[[".otherElements.textFields[\"Title\"]",".textFields[\"Title\"]"],[[[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/
    titleTextField.tap()
    titleTextField.typeText(bookTitle)
}
    
