//
//  MDI105_class3_demoApp.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//

import SwiftUI
import SwiftData

@main
struct MDI105_class3_demoApp: App {
    let modelContainer: ModelContainer
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(modelContainer)
        }
    }
    
    init() {
        var inMemory = false
        
#if DEBUG
        if CommandLine.arguments.contains("enable-testing") {
            inMemory = true
        }
#endif
        
        do {
            //configutation
            let configuration = ModelConfiguration(
                for: UploadedImage.self, Book.self, Author.self,
                isStoredInMemoryOnly: inMemory
            )
            // container
            modelContainer = try ModelContainer(
                for: UploadedImage.self, Book.self, Author.self,
                configurations: configuration
            )
        } catch {
            fatalError("Failed to load model container.")
        }
    }
}

