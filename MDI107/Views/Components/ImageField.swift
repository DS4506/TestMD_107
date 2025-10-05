//
//  ImageField.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/23/25.
//

import SwiftUI
import PhotosUI
import SwiftData

struct ImageField: View{
    
    // Image
    @Binding var image: UIImage?
    @State private var photosPickerItem: PhotosPickerItem? //{

    
    var body: some View {
        // In your view's body
        PhotosPicker(
            selection: $photosPickerItem,    // Binds to the selected item
            matching: .images,           // Filters for images only
            // matching: .any(of: [.images, .videos]
            // matching: .not(of: [.screenshots]
            photoLibrary: .shared()      // Use the device's shared library
        ) {
            // This is the label the user taps to open the picker
            //                        Label("Select Photo", systemImage: "photo")
            Image(uiImage: image ?? UIImage(resource: .defaultBook))
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width:100, height:100)
        }
        .onChange(of: photosPickerItem) { _ , _ in
            Task {
                if let photosPickerItem,
                   let imageData = try? await photosPickerItem.loadTransferable(type: Data.self) {
                    if let image = UIImage(data: imageData){
                        self.image = image
                    }
                }
            }
        }
    }
}

