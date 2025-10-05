//
//  StarRatingView.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//
import SwiftUI

// A custom view for the star rating input.
struct StarRatingView: View {
    @Binding var rating: Int
    
    var body: some View {
        HStack {
            ForEach(1...5, id: \.self) { star in
                Button(action: {
                    rating = star
                }) {
                    Image(systemName: star <= rating ? "star.fill" : "star")
                        .foregroundColor(.yellow).font(.title2)
                }.buttonStyle(.plain)
            }
        }
        // --- ADVANCED ACCESSIBILITY FOR CUSTOM CONTROLS ---
        .accessibilityElement(children: .ignore) // 1. Ignore the individual star buttons.
        .accessibilityLabel("Star rating") // 2. Provide a single label for the whole control.
        .accessibilityValue("\(rating) out of 5 stars") // 3. Announce the current value.
        .accessibilityAdjustableAction { direction in // 4. Allow changing the value with swipes.
            switch direction {
                case .increment:
                    if rating < 5 { rating += 1 }
                case .decrement:
                    if rating > 1 { rating -= 1 }
                default:
                    break
            }
        }
    }
}

#Preview {
    // A container view to test the binding
    struct StarRatingPreviewWrapper: View {
        @State private var rating = 3
        
        var body: some View {
            VStack(spacing: 30) {
                Text("Interactive Star Rating")
                StarRatingView(rating: $rating)
                
                Text("Current Rating: \(rating)")
                
                Divider()
                
                Text("Static Examples")
                // Test a 5-star rating
                StarRatingView(rating: .constant(5))
                
                // Test a 1-star rating
                StarRatingView(rating: .constant(1))
            }
            .padding()
        }
    }
    
    return StarRatingPreviewWrapper()
}
