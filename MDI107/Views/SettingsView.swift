//
//  SettingsView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/20/25.
//

import SwiftUI

// An enum for our appearance options
enum Appearance: String, CaseIterable {
    case light, dark, system
}

struct SettingsView: View {
    // @AppStorage connects these variables to UserDefaults for persistence.
    @AppStorage(SETTINGS_THEME_KEY) private var appearance: Appearance = .system
    @AppStorage(SETTINGS_GRID_COLUMN_NUMBERS_KEY) private var gridColumnCount: Int = 2
    @AppStorage(SETTINGS_GRID_SHOW_AUTHOR_KEY) private var showAuthorInGrid: Bool = true
    @AppStorage(SETTINGS_APP_ACCENT_COLOR_KEY) private var appAccentColorData: Color = .accentColor
    
    var body: some View {
        NavigationStack {
            let _ = print("re-rendering FavoritesView \(Color(appAccentColorData))")
            Form {
                Section(header: Text("Appearance")) {
                    Picker("Theme", selection: $appearance) {
                        ForEach(Appearance.allCases, id: \.self) { theme in
                            Text(theme.rawValue.capitalized).tag(theme)
                        }
                    }
                    
                    ColorPicker("Accent Color", selection: $appAccentColorData)
                }
                
                Section(header: Text("Favorites Grid")) {
                    Stepper("Columns: \(gridColumnCount)", value: $gridColumnCount, in: 2...4)
                    Toggle("Show Author Name", isOn: $showAuthorInGrid)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
