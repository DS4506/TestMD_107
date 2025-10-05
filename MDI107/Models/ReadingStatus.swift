//
//  ReadingStatus.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/9/25.
//

enum ReadingStatus: String, CaseIterable, Hashable, Codable {
    case planToRead = "Plan to Read"
    case reading = "Reading"
    case dropped = "Dropped"
    case finished = "Finished"
}
