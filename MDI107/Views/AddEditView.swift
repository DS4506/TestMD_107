//
//  EditView.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//

import SwiftUI
import PhotosUI
import SwiftData

struct AddEditView: View {
    // The view owns the ViewModel
    @StateObject private var viewModel: AddEditViewModel
    
    // The view gets the dismiss action from the environment to close itself
    @Environment(\.dismiss) var dismiss
    
    init(book: Book?, modelContext: ModelContext) {
        _viewModel = StateObject(wrappedValue: AddEditViewModel(book: book, modelContext: modelContext))
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Book cover")) {
                    // Bind the ImageField directly to the ViewModel's cover property
                    ImageField(image: $viewModel.cover)
                }
                
                Section(header: Text("Book Details")) {
                    // Bind all TextFields and Pickers to the ViewModel
                    TextField("Title", text: $viewModel.title)
                        .accessibilityIdentifier("titleTextField") // <-- ADD THIS
                    AuthorPickerField(selectedAuthor: $viewModel.author)
//                    TextField("Author", text: $viewModel.author)
                    
                    Picker("Status", selection: $viewModel.status) {
                        ForEach(ReadingStatus.allCases, id: \.self) { status in
                            Text(status.rawValue).tag(status)
                        }
                    }
                    Picker("Genre", selection: $viewModel.genre) {
                        ForEach(Genre.allCases, id: \.self) { genre in
                            Text(genre.rawValue).tag(genre)
                        }
                    }
                    TextEditor(text: $viewModel.desc)
                        .frame(height: 150)
                }
                
                Section(header: Text("My Rating & Review")) {
                    StarRatingView(rating: $viewModel.rating)
                    TextEditor(text: $viewModel.review)
                        .frame(height: 150)
                        .accessibilityIdentifier("reviewTextEditor") // <-- ADD THIS
                }
            }
            .navigationTitle(viewModel.navigationTitle)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.save()
                        dismiss()
                    }
                    .disabled(viewModel.isSaveDisabled)
                    .accessibilityIdentifier("saveButton") // <-- ADD THIS

                }
            }
        }
    }
}
