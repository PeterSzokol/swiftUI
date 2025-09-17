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
    let action: (() -> Void)?
    let modalViewAction: (modalName: String, modalView: (Binding<Bool>) -> any View)?
    
    @State private var showModal = false
    internal var didAppear: ((Self) -> Void)? // 1.
    
    public init(_ title: String, action: (() -> Void)? = nil, modalViewAction: (modalName: String, modalView: (Binding<Bool>) -> any View)? = nil) {
        self.title = title
        self.action = action
        self.modalViewAction = modalViewAction
    }
    
    public var body: some View {
        Button(action: {
            infrastructure.analytics.logEvent(name: "ButtonTap", parameters: ["cta":title])
            action?()
            if modalViewAction != nil {
                showModal = true
            }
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
        .sheet(isPresented: $showModal) {
            if let modalView = modalViewAction?.modalView {
                AnyView(modalView($showModal))
            }
        }
        .onChange(of: showModal) {
            if showModal == false, let modalName = modalViewAction?.modalName {
                infrastructure.analytics.logEvent(name: "DismissedModal", parameters: ["screen":modalName])
            }
        }.onAppear() {
            self.didAppear?(self)
        }
    }
}

#Preview {
    VStack {
        AppButton("normal") {
            print("hey")
        }
        AppButton("modal", modalViewAction: ("modalName", { showModal in
            AppButton("hey") {
                showModal.wrappedValue = false
            }
        }))
    }.environmentObject(
        Infrastructure(
            networking: MockNetworking(),
            analytics: MockAnalytics(),
            store: MockStore()))
}
