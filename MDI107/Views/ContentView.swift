//
//  ContentView.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    //    @State private var books: [Book] = getBooks()
    @Query var books: [Book]
    
    @AppStorage(SETTINGS_THEME_KEY) private var theme: Theme = .system
    @AppStorage(SETTINGS_APP_ACCENT_COLOR_KEY) private var appAccentColor: Color = .accentColor
    
    var colorScheme: ColorScheme? {
        switch(theme) {
        case .light:
            return .light
        case .dark:
            return .dark
        case .system:
            return nil
        }
    }
    
    var body: some View {
        let _ = books.forEach { print($0.title) }
        TabView {
            BookListView(books: books)
                .tabItem{
                    Label("My Books", systemImage: "books.vertical.fill")
                }
            AuthorListView()
                .tabItem {
                    Label("Authors", systemImage: "person.2.fill")
                }
            FavoritesView(books: books)
                .tabItem{
                    Label("Favorites", systemImage: "heart.fill")
                }
            SettingsView()
                .tabItem{
                    Label("Settings", systemImage: "gearshape")
                }
            PostListView()
                .tabItem{
                    Label("Posts", systemImage: "square.and.arrow.up")
                }
//            ImageViewer()
//                .tabItem{
//                    Label("Image Viewer", systemImage: "photo")
//                }
        }
        .tint(appAccentColor)
        .preferredColorScheme(colorScheme)
    }
}

#Preview {
    ContentView()
}
