//
//  ExampleContentView.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 03..
//

import SwiftUI
import Core
import CoreUI
import LocationFeature
import Infrastructure

struct ExampleContentView: View {
    @EnvironmentObject var pathManager: NavigationPathManager
    @EnvironmentObject var infrastructure: Infrastructure
    
    let model: ExampleContent
    let details: [ExampleDetail]
    
    @State private var showModal: Bool = false
    
    var body: some View {
        VStack {
            AppButton(
                model.buttons[0].text,
                action: {
                    pathManager.navigateTo(view: ExampleDetailView(model: details[0]))
                })
            AppButton(model.buttons[1].text) { showModal = true }
        }
        .padding()
        .onAppear() {
            infrastructure.analytics.logScreenView(screenName: "ExampleContentView", parameters: [:])
        }.modalFlow(isPresented: $showModal, analytics: infrastructure.analytics, modalName: "EditableLocationView", modalView: { showModal in
            AppNavigationBar(
                rootView: EditableLocationView(
                    callback: { showModal.wrappedValue = false }
                ))
        })
    }
}

#Preview {
    AppNavigationBar(rootView: ExampleContentView(
        model: ExampleContent(navigationTitle: "hey", text: "ho", buttons: [ButtonText("hey"), ButtonText("ho")]),
        details: [
            ExampleDetail("yo"),
            ExampleDetail("yo2")
        ]))
    .environmentObject(
        Infrastructure(
            networking: MockNetworking(),
            analytics: MockAnalytics(),
            store: MockStore()))
}
