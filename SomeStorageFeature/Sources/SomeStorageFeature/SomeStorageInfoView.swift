//
//  SomeStorageInfoView.swift
//  SomeStorageFeature
//
//  Created by Peter Karoly Szokol on 2025. 09. 16..
//

import SwiftUI
import CoreUI
import Core

public struct SomeStorageInfoView: View {
    @EnvironmentObject var specialValueService: SpecialValueService
    
    public init() {}
    
    public var body: some View {
        VStack(spacing: 25) {
            AppText("Currently special value is set to: \(specialValueService.specialValue ? "on" : "off")", style: .callout)
            AppButton("Click here to change it",
                      modalViewAction: ("something", { _ in
                AppNavigationBar(rootView: SomeStorageSettingView())
            }))
        }
    }
    
    func didTapChangeSpecialValue() {
        AppNavigationBar(rootView: SomeStorageSettingView())
    }
}

#Preview {
    let infrastructure = Infrastructure(
        networking: MockNetworking(),
        analytics: MockAnalytics(),
        store: MockStore())
    SomeStorageInfoView()
        .padding()
        .environmentObject(infrastructure)
        .environmentObject(SpecialValueService(infrastructure.store))
}
