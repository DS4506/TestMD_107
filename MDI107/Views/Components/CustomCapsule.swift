//
//  CustomCapsule.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 8/20/25.
//

import SwiftUI

struct CustomCapsule: View {
    var text: String
    var color = Color.accentColor
    
    public var body: some View {
        Text(text)
            .font(.caption)
            .fontWeight(.bold)
            .padding(8)
            .background(Color.accentColor.opacity(0.2))
            .clipShape(Capsule())
    }
}
