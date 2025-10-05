//
//  AddEditAuthorModel.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

//
//  AddEditViewModel.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import SwiftUI
import SwiftData

@MainActor
class AddEditAuthorViewModel: ObservableObject {
    // Published Properties for Form Fields
    @Published var name: String = ""
    @Published var bio: String = ""
    @Published var photo: UIImage? = nil
    
    // Private properties
    private var authorToEdit: Author?
    private let modelContext: ModelContext
    
    // Computed properties
    var navigationTitle: String {
        authorToEdit == nil ? "Add Author" : "Edit Author"
    }
    
    var isSaveDisabled: Bool {
        name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    // var addEditview = AddEditViewModel(book:nil, modelContext:modelContext) <this is an instance
    
    init(author: Author?, modelContext: ModelContext) {
        self.authorToEdit = author
        self.modelContext = modelContext
        
        // If an author is passed in, populate the form fields from its data
        if let author {
            name = author.name
            if(author.bio != nil){
                bio = author.bio!
            }
            if let photoData = author.photo {
                photo = UIImage(data: photoData)
            }
        }
    }
    
    // Intent Methods
    func save() {
        // Use the existing author or create a new one
        let author = authorToEdit ?? Author(name: "")
        
        // Update its properties from the form fields
        author.name = name
        author.bio = bio
        if let photoImage = photo {
            author.photo = photoImage.jpegData(compressionQuality: 0.8)
        }
        
        // If it's a new book, insert it into the context
        if authorToEdit == nil {
            modelContext.insert(author)
        }
        
        // Try to save the changes
        do {
            try modelContext.save()
        } catch {
            print("Failed to save author: \(error)")
        }
    }
}
