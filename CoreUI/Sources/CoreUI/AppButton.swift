//
//  Button.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 04..
//

import SwiftUI

public struct AppButton: View {
    let title: String
    let action: () -> Void
    
    public init(_ title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundColor(.black)
                .padding(15)
                .background(.white)
                .cornerRadius(5)
                .overlay(
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.black, lineWidth: 2)
                )
        }.padding(5)
    }
}

#Preview {
    AppButton("test title") {
        
    }
}
