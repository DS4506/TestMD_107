//
//  AddEditAuthorView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import SwiftUI
import PhotosUI
import SwiftData

struct AddEditAuthorView: View {
    // The view owns the ViewModel
    @StateObject private var viewModel: AddEditAuthorViewModel
    
    // The view gets the dismiss action from the environment to close itself
    @Environment(\.dismiss) var dismiss
    
    init(author: Author?, modelContext: ModelContext) {
        _viewModel = StateObject(wrappedValue: AddEditAuthorViewModel(author: author, modelContext: modelContext))
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Author Photo")) {
                    // Bind the ImageField directly to the ViewModel's cover property
                    ImageField(image: $viewModel.photo)
                }
                
                Section(header: Text("Author Details")) {
                    // Bind all TextFields and Pickers to the ViewModel
                    TextField("Name", text: $viewModel.name)
                    TextEditor(text: $viewModel.bio)
                        .frame(height: 150)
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
                }
            }
        }
    }
}
