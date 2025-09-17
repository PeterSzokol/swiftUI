//
//  AppToggle.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 16..
//

import SwiftUI
import Core

public struct AppToggle: View {
    @EnvironmentObject var infrastructure: Infrastructure
    let title: String
    @Binding var isOn: Bool
    private let padding: CGFloat = 5
    
    public init(_ title: String, isOn: Binding<Bool>) {
        self.title = title
        self._isOn = isOn
    }

    public var body: some View {
        Toggle(title, isOn: $isOn)
            .toggleStyle(BlackAndWhiteToggleStyle())
            .onChange(of: isOn) {
                infrastructure.analytics.logEvent(name: isOn ? "SwitchOn" : "SwitchOff", parameters: ["title":title])
            }
    }
}

struct BlackAndWhiteToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            Spacer()
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(configuration.isOn ? Color.black : Color.white)
                    .frame(width: 50, height: 30)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray, lineWidth: 1)
                    )

                Circle()
                    .fill(configuration.isOn ? Color.white : Color.black)
                    .frame(width: 24, height: 24)
                    .offset(x: configuration.isOn ? 10 : -10)
                    .animation(.easeInOut(duration: 0.2), value: configuration.isOn)
            }
            .onTapGesture {
                configuration.isOn.toggle()
            }
        }
    }
}

#Preview {
    @Previewable @State var isOn = false
    VStack {
        AppToggle("Title of toggle", isOn: $isOn)
    }
    .padding()
    .environmentObject(
        Infrastructure(
            networking: MockNetworking(),
            analytics: MockAnalytics(),
            store: MockStore()))
}
