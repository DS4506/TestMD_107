//
//  FilterView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/18/25.
//
import SwiftUI

struct FiltersView: View {
    @Binding var selectedGenre: Genre?
    @Binding var selectedStatus: ReadingStatus?
    
    // Environment property to dismiss the sheet
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form{
                Section(header: Text("Filter by genre")) {
                    Picker("Genre", selection: $selectedGenre) {
                        Text("All").tag(nil as Genre?)
                        ForEach(Genre.allCases, id: \.self) { genre in
                            Text(genre.rawValue).tag(genre)
                        }
                    }
                }
                Section(header: Text("Filter by Status")) {
                    Picker("Status", selection: $selectedStatus) {
                        Text("All").tag(nil as ReadingStatus?)
                        ForEach(ReadingStatus.allCases, id: \.self) { status in
                            Text(status.rawValue).tag(status)
                        }
                    }
                }
            }
            .navigationTitle("Filter Options")
            .toolbar {
                // Toolbar items for applying or clearing filters
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Clear") {
                        selectedGenre = nil
                        selectedStatus = nil
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Apply") { dismiss() }
                }
            }
        }
    }
}
