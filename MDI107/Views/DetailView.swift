//
//  DetailView.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//

import SwiftUI
import SwiftData

struct DetailView: View {
    @StateObject private var viewModel: DetailViewModel
    
    let modelContext: ModelContext
    
    init(book: Book, modelContext: ModelContext) {
        _viewModel = StateObject(wrappedValue: DetailViewModel(book: book, modelContext: modelContext))
        self.modelContext = modelContext
    }
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.gray.opacity(0.1), .gray.opacity(0.3)]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            ScrollView {
                // All data is now read from the ViewModel
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Image(uiImage: viewModel.bookImage ?? UIImage(systemName: "book")!)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 100, maxHeight: 150)
                            .padding(.vertical,20)
                        VStack {
                            Text(viewModel.book.title)
                                .font(.system(size: 36, weight: .bold, design: .serif))
                            Text("by \(viewModel.book.author?.name ?? "Unknown")")
                                .font(.headline).foregroundColor(.secondary)
                        }
                    }
                    
                    HStack {
                        CustomCapsule(text: viewModel.book.status.rawValue)
                        Spacer()
                        // The button now calls the ViewModel's method directly
                        Button(action: {
                            viewModel.toggleFavorite()
                        }) {
                            Image(systemName: viewModel.book.isFavorite ? "heart.fill" : "heart")
                                .foregroundColor(viewModel.book.isFavorite ? .red : .secondary)
                        }
                        .buttonStyle(.plain)
                        .font(.largeTitle)
                        .accessibilityIdentifier("favoriteButton")
                    }
                    if viewModel.book.genre != nil{
                        CustomCapsule(text:viewModel.book.genre!.rawValue, color: .secondary)
                    }
                    
                    if !viewModel.book.desc.isEmpty {
                        VStack(alignment: .leading) {
                            Text(viewModel.book.desc)
                        }
                    }
                    
                    if !viewModel.book.review.isEmpty || viewModel.book.rating != 0 {
                        VStack(alignment: .leading) {
                            Text("My Review").font(.title2).fontWeight(.bold)
                            HStack {
                                ForEach(1...5, id: \.self) { star in
                                    Image(systemName: star <= viewModel.book.rating ? "star.fill" : "star")
                                        .foregroundColor(.yellow)
                                }
                            }
                            .accessibilityLabel("\(String(describing: viewModel.book.rating)) out of 5 stars") // Simple label for the stars
                            .padding()
                            Text(viewModel.book.review)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Edit") { viewModel.showingEditSheet = true }
                    .accessibilityIdentifier("editButton") // <-- ADD THIS
            }
        }
        .sheet(isPresented: $viewModel.showingEditSheet) {
            // The sheet still presents the AddEditView
            AddEditView(book: viewModel.book, modelContext: modelContext)
        }
    }
}

