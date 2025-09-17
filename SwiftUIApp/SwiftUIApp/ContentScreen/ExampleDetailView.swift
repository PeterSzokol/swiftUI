//
//  ExampleDetailView.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 09..
//

import SwiftUI
import Core
import CoreUI
import SomeStorageFeature

struct ExampleDetailView: View {
    @EnvironmentObject var infrastructure: Infrastructure
    let model: ExampleDetail
    
    var body: some View {
        VStack {
            AppText(model.title)
            SomeStorageInfoView()
        }.padding()
        .navigationTitle("Detail View")
        .onAppear() {
            infrastructure.analytics.logScreenView(screenName: "ExampleDetailView", parameters: [:])
        }
    }
}
