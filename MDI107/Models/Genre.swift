//
//  Genre.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/18/25.
//

enum Genre: String, CaseIterable, Hashable, Codable {
    case classic = "Classic"
    case fantasy = "Fantasy"
    case terror = "Terror"
    case dystopia = "Dystopia"
    case scifi = "Sci-Fi"
    case nonfiction = "Non-Fiction"
    case romance = "Romance"
    case western = "Western"
}
