//
//  AuthorPickerField.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import SwiftUI
import SwiftData

struct AuthorPickerField: View {
    // A binding to the book's optional author
    @Binding var selectedAuthor: Author?
    
    // Query to fetch all existing authors for the picker
    @Query(sort: \Author.name) private var allAuthors: [Author]
    @Environment(\.modelContext) private var modelContext
    
    // State to control the "Add Author" sheet
    @State private var isShowingAddAuthorSheet = false
//    @State private var newAuthorName = ""
    
    var body: some View {
        HStack {
            Picker("Author", selection: $selectedAuthor) {
                // A placeholder for when no author is selected
                Text("Select an author").tag(nil as Author?)
                
                // List all existing authors
                ForEach(allAuthors) { author in
                    Text(author.name).tag(author as Author?)
                }
            }
            .pickerStyle(.menu)
            
            // Button to open the sheet for adding a new author
            Button(action: { isShowingAddAuthorSheet.toggle() }) {
                Image(systemName: "plus.circle.fill")
            }
            .buttonStyle(.plain)
            .foregroundColor(.accentColor)
        }
        .sheet(isPresented: $isShowingAddAuthorSheet) {
            AddEditAuthorView(author:nil, modelContext: modelContext)
        }
    }
    
    // A computed property for the sheet's view content
//    private var addNewAuthorSheet: some View {
//        NavigationStack {
//            Form {
//                TextField("Author Name", text: $newAuthorName)
//            }
//            .navigationTitle("New Author")
//            .toolbar {
//                ToolbarItem(placement: .cancellationAction) {
//                    Button("Cancel") { isShowingAddAuthorSheet = false }
//                }
//                ToolbarItem(placement: .confirmationAction) {
//                    Button("Save") {
//                        // Create the new author
//                        let newAuthor = Author(name: newAuthorName)
//                        // Insert it into the database
//                        modelContext.insert(newAuthor)
//                        
//                        // Select the newly created author
//                        selectedAuthor = newAuthor
//                        
//                        // Clear the text field and close the sheet
//                        newAuthorName = ""
//                        isShowingAddAuthorSheet = false
//                    }
//                    .disabled(newAuthorName.isEmpty)
//                }
//            }
//        }
//    }
}
