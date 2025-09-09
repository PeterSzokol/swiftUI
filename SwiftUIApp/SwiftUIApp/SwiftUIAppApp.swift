//
//  SwiftUIAppApp.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 03..
//

import Core
import Infrastructure
import CoreUI
import SwiftUI

@main
struct SwiftUIAppApp: App {
    @State private var appState: ScreenState = .loading
    @State private var appData: AppData? = nil
    
    var body: some Scene {
        WindowGroup {
            switch appState {
            case .error:
                AppText("error", style: .callout)
            case .loading:
                SplashView().task { await loadAppData() }
            case .loaded:
                if let appData {
                    AppTabBar(
                        tabs: appData.tabBarItems.enumerated().map { index, item in
                            TabItem(
                                title: item.title,
                                systemImage: item.iconName,
                                view: viewForTab(index, appData: appData)
                            )
                        }
                    )
                }
            }
        }
    }
    
    @ViewBuilder
    func viewForTab(_ tabIndex: Int, appData: AppData) -> some View {
        switch tabIndex {
        case 0: AppText("first")
        case 1: AppNavigationBar(rootView: ContentView(
            model: appData.content, details: appData.details))
        default: AppText("unknown")
        }
    }
    
    func loadAppData() async {
        let result = await DummyNetworking().request(URL(string: "http://asd.com")!)
        switch result {
        case .success(let data):
            do {
                appState = .loaded
                appData = try JSONDecoder().decode(AppData.self, from: data)
            } catch {
                appState = .error
            }
        case .failure(_):
            appState = .loading
        }
    }
}
