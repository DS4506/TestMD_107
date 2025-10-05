//
//  loadImage.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/23/25.
//

// This function uses our helper to load the image from device storage.
import Foundation
import SwiftUI
import SwiftData

func getBookImage(imageId: PersistentIdentifier) -> UIImage {
    @Environment(\.modelContext) var modelContext
    let _ = print("Loading image \(imageId)")
    var bookImage: UIImage? {
        guard imageId != nil,
              let retrievedModel = modelContext.model(for: imageId) as? UploadedImage,
              let imageData = retrievedModel.imageData! as Data? else {
            return UIImage(systemName: "book")
        }
        return UIImage(data:imageData)
    }
    
    return bookImage!;
}

//saveImageToSwiftData
func saveBookImage(imageData: UIImage) -> ( _ : PersistentIdentifier){
    @Environment(\.modelContext) var modelContext
    
    let newImage = UploadedImage(imageData: imageData.jpegData(compressionQuality: 0.8))
    modelContext.insert(newImage)
    do {
        try modelContext.save()
    } catch {
        print("Error saving image: \(error)")
    }
    return newImage.persistentModelID
}
