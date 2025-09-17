//
//  AppTab.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 04..
//

import SwiftUI
import Core

public struct TabItem {
    let title: String
    let systemImage: String
    let view: any View   // Stores the screen associated with the tab

    public init(title: String, systemImage: String, view: any View) {
        self.title = title
        self.systemImage = systemImage
        self.view = view
    }
}

public struct AppTabBar: View {
    @EnvironmentObject var infrastructure: Infrastructure
    public let tabs: [TabItem]
    @State private var selectedTab: Int = 0

    public init(tabs: [TabItem]) {
        self.tabs = tabs
    }

    public var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(Array(tabs.enumerated()), id: \.0) { index, tab in
                AnyView(tab.view
                    .tabItem {
                        Label(tab.title, systemImage: tab.systemImage)
                    }
                    .tag(index)
                )
            }
        }
        .onChange(of: selectedTab) {
            infrastructure.analytics.logEvent(name: "TabTap", parameters: ["screen":tabs[selectedTab].title])
        }
        .accentColor(.black)
    }
}

#Preview {
    AppTabBar(tabs: [
        TabItem(title: "first", systemImage: "house", view: AppText("hey")),
        TabItem(title: "second", systemImage: "magnifyingglass", view: AppNavigationBar(rootView: RootView())),
        
    ]).environmentObject(
        Infrastructure(
            networking: MockNetworking(),
            analytics: MockAnalytics(),
            store: MockStore()))
}
