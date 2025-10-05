//
//  AuthorDetailView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/30/25.
//

import SwiftUI

struct AuthorDetailView: View {
    let author: Author
    
    private var gridLayout: [GridItem] {
        [GridItem(.adaptive(minimum: 120))]
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(author.name)
                    .font(.largeTitle.bold())
                
                // INTENTIONAL RUNTIME CRASH BUG
                // The 'bio' property is optional, but we are force-unwrapping it.
                // If an author is created without a bio, this line will crash the app.
                Text(author.bio!)
                    .font(.body)
                
                Divider()
                
                Text("Books")
                    .font(.title2.bold())
                
                LazyVGrid(columns: gridLayout) {
                    ForEach(author.books) { book in
                        SquareCardView(book: book)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Author Details")
    }
}
