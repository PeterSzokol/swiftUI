//
//  AppTextField.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 15..
//

import SwiftUI

public struct AppTextField: View {
    let title: String
    let textFieldHint: String
    let text: Binding<String>
    private let padding: CGFloat = 5
    
    public init(_ title: String, textFieldHint: String, text: Binding<String>) {
        self.title = title
        self.textFieldHint = textFieldHint
        self.text = text
    }

    public var body: some View {
        VStack(alignment: .leading) {
            AppText(title)
            TextField(textFieldHint, text: text)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.top, padding)
        }
    }
}

#Preview {
    @State var text = ""
    VStack(spacing: 10) {
        AppTextField("Title of text field", textFieldHint: "Enter text here", text: $text)
    }
}
