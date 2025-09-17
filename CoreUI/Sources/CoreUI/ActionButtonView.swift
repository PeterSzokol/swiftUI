//
//  ActionButtonView.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 15..
//

import SwiftUI

public struct ActionButtonView: View {
    let content: View
    let title: String
    let action: () -> Void
    
    public init(_ content: View, title: String, action: @escaping () -> Void) {
        self.content = content
        self.title = title
        self.action = action
    }
    
    public var body: some View {
        VStack() {
            ScrollView {
                AnyView(content)
                    .padding(15)
                
                Spacer()
            }
            
            AppButton(title, action: action)
        }
    }
}

#Preview {
    ActionButtonView(AppText("something"), title: "test action button", action: {
        
    })
}
