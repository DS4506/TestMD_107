//
//  AuthorListView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import SwiftUI
import SwiftData

struct AuthorListView: View {
    @Query(sort: \Author.name) var authors: [Author]
    @Environment(\.modelContext) var modelContext
    @State private var isShowingAddBookSheet: Bool = false
    
    // INTENTIONAL PERFORMANCE BOTTLENECK
    private func performExpensiveCalculation() {
//        var result = Int.random(in: 1...500000)
//        var guess = Int.random(in: 1...500000)
//        while (result != guess) {
//            print("Calculating...")
//            guess = Int.random(in: 1...500000)
//        }
        print("Finished expensive calculation.")
    }
    
    var body: some View {
        // We call the slow function right before the body is computed,
        // which will block the UI from appearing.
        NavigationStack {
            VStack{
                if authors.count > 0 {
                    List(authors) { author in
                        NavigationLink(value: author) {
                            Text(author.name)
                        }
                    }
                }
                else{
                    Text("No authors yet");
                }
            }
            .navigationTitle("Authors")
            .navigationDestination(for: Author.self) { author in
                AuthorDetailView(author: author)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    // Actions now modify the ViewModel's published properties.
                    Button(action: { isShowingAddBookSheet.toggle() }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .accessibilityLabel("Add new author")
                }
            }
            .sheet(isPresented: $isShowingAddBookSheet) {
                AddEditAuthorView(author: nil, modelContext: modelContext)
            }
        }
        .onAppear{
            Task.detached(priority: .background){
                await performExpensiveCalculation()
            }
        }
    }
}
