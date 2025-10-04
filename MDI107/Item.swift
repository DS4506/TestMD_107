//
//  Item.swift
//  MDI107
//
//  Created by Jorge Gabriel Marin Urias on 10/4/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
