//
//  Button.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 04..
//

import SwiftUI
import Core

public struct AppButton: View {
    @EnvironmentObject var infrastructure: Infrastructure
    let title: String
    let action: (() -> Void)
    
    @State private var showModal = false
    
    public init(_ title: String, action: @escaping (() -> Void)) {
        self.title = title
        self.action = action
    }
    
    public var body: some View {
        Button(action: {
            infrastructure.analytics.logEvent(name: "ButtonTap", parameters: ["cta":title])
            action()
        }) {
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
        }
        .accessibilityLabel(title)
        .padding(5)
    }
}

#Preview {
    VStack {
        AppButton("normal") {
            print("hey")
        }
    }.environmentObject(
        Infrastructure(
            networking: MockNetworking(),
            analytics: MockAnalytics(),
            store: MockStore()))
}
