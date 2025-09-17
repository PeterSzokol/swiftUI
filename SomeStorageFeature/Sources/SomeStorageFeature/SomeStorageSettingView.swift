// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI
import CoreUI
import Core

public struct SomeStorageSettingView: View {
    @EnvironmentObject var specialValueService: SpecialValueService
    
    @State private var specialValue: Bool = false
    @State private var isLoaded = false
    
    public init() {}
    
    public var body: some View {
        VStack(spacing: 25) {
            AppText("Some explanation for this very special value that shows up throughout the application")
            AppToggle("Special Value", isOn: $specialValueService.specialValue)
            AppText("Maybe some legal texts or something", style: .callout)
        }
        .padding(25)
    }
}

#Preview {
    let infrastructure = Infrastructure(
        networking: MockNetworking(),
        analytics: MockAnalytics(),
        store: MockStore())
    SomeStorageSettingView()
        .environmentObject(infrastructure)
        .environmentObject(SpecialValueService(infrastructure.store))
}
