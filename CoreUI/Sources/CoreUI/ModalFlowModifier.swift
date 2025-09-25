//
//  ModalFlowModifier.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 18..
//

import SwiftUI
import Core

struct ModalFlowModifier<ModalContent: View>: ViewModifier {
    @Binding var isPresented: Bool
    let analytics: Analytics
    let modalView: (Binding<Bool>) -> ModalContent
    let modalName: String

    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented) {
                modalView($isPresented)
            }
            .onChange(of: isPresented) { newValue in
                if !newValue {
                    analytics.logEvent(name: "DismissedModal", parameters: ["screen": modalName])
                }
            }
    }
}

extension View {
    public func modalFlow<ModalContent: View>(
        isPresented: Binding<Bool>,
        analytics: Analytics,
        modalName: String,
        @ViewBuilder modalView: @escaping (Binding<Bool>) -> ModalContent
    ) -> some View {
        modifier(ModalFlowModifier(isPresented: isPresented, analytics: analytics, modalView: modalView, modalName: modalName))
    }
}
