//
//  ListView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/13/25.
//
import SwiftUI

struct BookListView: View {
    // The view now owns a StateObject, which is the single source of truth for its state.
    @StateObject private var viewModel: BookListViewModel
    
    @Environment(\.modelContext) private var modelContext
    
    // The initializer now creates the ViewModel, passing in the books.
    // way to initialize a StateObject with parameters.
    init(books: [Book]) {
        // There's currently a bug where when we add a book, it doesn't update this list correctly
        let _ = books.forEach { print("Booklist book:\($0.title)") }
        _viewModel = StateObject(wrappedValue: BookListViewModel(books: books))
    }
    
    var body: some View {
        NavigationView {
            // The list now reads its data directly from the ViewModel.
            let _ = viewModel.filteredBooks.forEach { print("Booklist filtered:\($0.title)") }
            List(viewModel.filteredBooks) { book in
                NavigationLink(destination: DetailView(book: book, modelContext: modelContext)) {
                    LinkView(book: book)
                }
            }
            .navigationTitle("My Books")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    // Actions now modify the ViewModel's published properties.
                    Button(action: { viewModel.isShowingAddBookSheet.toggle() }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .accessibilityLabel("Add new book")
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { viewModel.isShowingFiltersSheet.toggle() }) {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }
                    .accessibilityLabel("Filter books")
                }
            }
            // Sheets are now bound to the ViewModel's published properties.
            .sheet(isPresented: $viewModel.isShowingAddBookSheet) {
                AddEditView(book: nil, modelContext: modelContext)
            }
            .sheet(isPresented: $viewModel.isShowingFiltersSheet) {
                // The FiltersView bindings now connect to the ViewModel.
                FiltersView(
                    selectedGenre: $viewModel.selectedGenre,
                    selectedStatus: $viewModel.selectedStatus
                )
            }
        }
    }
}
