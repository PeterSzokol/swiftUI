//
//  PlaceHolderView.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 15..
//

import SwiftUI

public struct PlaceHolderView: View {
    let text: String
    
    public init(_ text: String) {
        self.text = text
    }

    public var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(height: 200)
                .cornerRadius(10)
            Text(text)
                .foregroundColor(.gray)
                .italic()
        }
    }
}

#Preview {
    @State var text = ""
    VStack(spacing: 10) {
        PlaceHolderView("Map/Current Location Placeholder")
    }
}
