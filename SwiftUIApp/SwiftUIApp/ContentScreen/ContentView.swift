//
//  ContentView.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 03..
//

import SwiftUI
import Core
import CoreUI

struct ContentView: View {
    @EnvironmentObject var pathManager: NavigationPathManager
    
    let model: Content
    let details: [Detail]
    
    var body: some View {
        VStack {
            AppButton(
                model.buttons[0].text,
                action: { pathManager.navigateTo(view: DetailView(model: details[0]))
                })
            AppButton(
                model.buttons[1].text,
                action: {
                    pathManager.navigateTo(view: DetailView(model: details[1]))
                })
        }
        .padding()
    }
}

#Preview {
    AppNavigationBar(rootView: ContentView(
        model: Content(navigationTitle: "hey", text: "ho", buttons: [ButtonText("hey"), ButtonText("ho")]),
        details: [
            Detail("yo"),
            Detail("yo2")
        ]))
}
