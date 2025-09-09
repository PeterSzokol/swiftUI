//
//  AppText.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 05..
//

import SwiftUI

public struct AppText: View {
    let title: String
    let style: Style
    private let padding: CGFloat = 15
    
    public enum Style {
        case title
        case body
        case callout
    }

    public init(_ title: String, style: Style = .body) {
        self.title = title
        self.style = style
    }

    public var body: some View {
        switch style {
        case .title:
            Text(title)
                .font(.title)
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .padding(.horizontal, padding)
        case .body:
            Text(title)
                .font(.body)
                .foregroundColor(.black)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, padding)
        case .callout:
            Text(title)
                .font(.callout)
                .foregroundColor(.red)
                .frame(maxWidth: .infinity, alignment: .leading)
                .multilineTextAlignment(.leading)
                .padding(.horizontal, padding)
        }
    }
}

#Preview {
    VStack(spacing: 10) {
        AppText("This is a title", style: .title)
        AppText("This is body text with the default style, and its a long long text")
        AppText("This is red text with a custom font", style: .callout)
    }
}
