//
//  SquareCard.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/13/25.
//

import SwiftUI

struct SquareCardView: View {
    var book: Book //SquareCard doesnt edit
    
    // Read the setting to show/hide the author
    @AppStorage(SETTINGS_GRID_SHOW_AUTHOR_KEY) private var showAuthorInGrid: Bool = true
    
    var body: some View {
        VStack {
            Text(book.title)
                .frame(maxWidth: .infinity) // We want the text 
                .font(.headline) // assignment
                .foregroundColor(.white)
                .lineLimit(2) // Good for titles that might wrap
                .multilineTextAlignment(.center)
                .padding()
                .background(LinearGradient(
                    colors: [.clear, .black.opacity(0.8)],
                    startPoint: .bottom,
                    endPoint: .top
                ))
            Spacer() // Pushes content to top and bottom
            if showAuthorInGrid {
                Text(book.author?.name ?? "No author specified")
                    .frame(maxWidth: .infinity)
                    .font(.subheadline) // assignment
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .padding(4)
                    .background(LinearGradient(
                        colors: [.clear, .black.opacity(0.8)],
                        startPoint: .top,
                        endPoint: .bottom
                    ))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Image(uiImage: book.cover != nil ? UIImage(data: Data(book.cover!))! : UIImage(systemName: "book")!)
                        .resizable()
                        .scaledToFill().opacity(0.9))
        .aspectRatio(1, contentMode: .fit)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    struct Wrapper : View {
        var body: some View {
            
            SquareCardView(book: NEW_BOOK )
        }
    }
    return Wrapper()
}
