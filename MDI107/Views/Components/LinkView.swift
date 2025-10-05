//
//  LinkView.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//

import SwiftUI
import SwiftData

struct LinkView: View{
    @Environment(\.modelContext) var modelContext
    
    let book: Book
    
    var bookImage: UIImage? {
        guard book.cover != nil,
              let imageData = book.cover as Data? else {
            return UIImage(systemName: "book")
        }
        return UIImage(data:imageData)
    }
    
    var body: some View {
        HStack{
            ZStack{
                Image(uiImage:bookImage!)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 48, maxHeight: 48)
                if book.isFavorite {
                    VStack{
                        Spacer()
                        HStack{
                            Spacer()
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                        }
                    }
                }
            }.frame(maxWidth: 48, maxHeight: 48)
            Text(book.title)
        }
    }
}
