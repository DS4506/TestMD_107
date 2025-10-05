//
//  FavoritesView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/13/25.
//

import SwiftUI
import SwiftData

struct FavoritesView: View {
    // The view now owns the ViewModel as its source of truth
    @StateObject private var viewModel: FavoritesViewModel
    
    @Environment(\.modelContext) private var modelContext
    
    // The grid layout is a pure UI concern, so it can stay here
    @AppStorage(SETTINGS_GRID_COLUMN_NUMBERS_KEY) private var gridColumnNumber: Int = 2
    private var gridLayout: [GridItem] {
        Array(repeating: GridItem(), count: gridColumnNumber)
    }
    
    // The initializer creates the ViewModel and passes the necessary data
    init(books: [Book]) {
        _viewModel = StateObject(wrappedValue: FavoritesViewModel(books: books))
        self.books = books
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                // The view reads the filtered list directly from the ViewModel
                if viewModel.favoriteBooks.isEmpty {
                    Spacer()
                    VStack(alignment: .center) {
                        if viewModel.selectedGenre != nil || viewModel.selectedStatus != nil {
                            Text("No books match your selection.")
                                .font(.headline)
                        } else {
                            Text("No favorite books yet.")
                                .font(.headline)
                        }
                    }
                    Spacer()
                } else {
                    LazyVGrid(columns: gridLayout) {
                        // The ForEach loop iterates over the ViewModel's data
                        ForEach(viewModel.favoriteBooks) { book in
                            NavigationLink(value: book.id) {
                                SquareCardView(book: book)
                            }
                        }
                    }.padding()
                }
            }
            .navigationTitle("My Favorite Books")
            .navigationDestination(for: PersistentIdentifier.self) { bookID in
                // The navigation destination logic still needs the original book list,
                // which is now encapsulated within the ViewModel. We can pass it from there
                // if needed, or keep the original array for this purpose.
                // For simplicity, we'll keep the view's original property for now.
                // A more advanced solution might involve passing a closure from the view
                // to the ViewModel.
                if let book = books.first(where: { $0.id == bookID }) {
                    DetailView(book: book, modelContext: modelContext)
                } else {
                    Text("Book not found;")
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    // The button now modifies the ViewModel's state
                    Button(action: { viewModel.isShowingFiltersSheet.toggle() }) {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }.accessibility(label: Text("Filter books"))
                }
            }
            .sheet(isPresented: $viewModel.isShowingFiltersSheet) {
                // The sheet's bindings connect directly to the ViewModel
                FiltersView(
                    selectedGenre: $viewModel.selectedGenre,
                    selectedStatus: $viewModel.selectedStatus
                )
            }
        }
    }
    
    // Keep the original books property for navigationDestination
    private var books: [Book]
}

func filterFavoriteBooks(books: [Book], selectedGenre: Genre? = nil, selectedStatus: ReadingStatus? = nil, author: String? = nil) -> [Book]{
    return books.filter {
        $0.isFavorite
        && (
            selectedGenre == nil
            || $0.genre == selectedGenre
        )
        && (
            selectedStatus == nil
            || $0.status == selectedStatus
        )
    }
}

