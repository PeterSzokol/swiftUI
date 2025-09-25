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
import SomeStorageFeature

@main
struct SwiftUIAppApp: App {
    @State private var appState: ScreenState = .loading
    @State private var appData: AppData? = nil
    @StateObject private var infrastructure: Infrastructure = .init(networking: DummyNetworking(), analytics: PrintAnalytics(), store: UserDefaultsStore())
    @StateObject private var specialValueService: SpecialValueService = .init(UserDefaultsStore())
    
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
                                    .environmentObject(infrastructure)
                            )
                        }
                    )
                    .environmentObject(infrastructure)
                    .environmentObject(specialValueService)
                    .task {
                        await specialValueService.loadSpecialValue()
                    }
                }
            }
        }
    }
    
    @ViewBuilder
    func viewForTab(_ tabIndex: Int, appData: AppData) -> some View {
        switch tabIndex {
        case 0: DDPView(viewModel: AnyViewStructure(ExampleDDPViewModel())) //SomeStorageSettingView()
        case 1: AppNavigationBar(rootView: ExampleContentView(
            model: appData.content, details: appData.details))
        default: AppText("unknown")
        }
    }
    
    func loadAppData() async {
        let result = await infrastructure.networking.request(URL(string: "http://asd.com")!)
        switch result {
        case .success(let data):
            do {
                appState = .loaded
                appData = try JSONDecoder().decode(AppData.self, from: data)
            } catch {
                appState = .error
            }
        case .failure(_):
            appState = .error
        }
    }
}
