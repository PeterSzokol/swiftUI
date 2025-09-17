//
//  AppNavigationBar.swift
//  CoreUI
//
//  Created by Peter Karoly Szokol on 2025. 09. 04..
//

import SwiftUI
import Combine
import Core

public struct AppNavigationBar: View {
    @StateObject private var pathManager = NavigationPathManager()
    @EnvironmentObject var infrastructure: Infrastructure
    let rootView: any View
    
    public init(rootView: any View) {
        self.rootView = rootView
    }
    
    public var body: some View {
        NavigationStack(path: $pathManager.path) {
            AnyView(rootView)
                .environmentObject(pathManager)
                .navigationDestination(for: NavigationDestination.self) { destination in
                    configureDestinationView(destination.view)
                }
        }
        .tint(.black)
        .onAppear {
            setupBackButtonAnalytics()
        }
    }
    
    private func configureDestinationView<V: View>(_ view: V) -> some View {
        view
            .toolbarBackground(Color.white, for: .automatic)
            .toolbarBackground(.visible, for: .automatic)
    }
    
    private func setupBackButtonAnalytics() {
        pathManager.onBackButtonPressed = {
            infrastructure.analytics.logEvent(name: "BackNavigation", parameters: [:])
        }
    }
}

struct NavigationDestination: Hashable, Equatable {
    let id = UUID()
    let view: AnyView

    init<V: View>(view: V) {
        self.view = AnyView(view)
    }

    static func == (lhs: NavigationDestination, rhs: NavigationDestination) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

public class NavigationPathManager: ObservableObject {
    @Published var path = NavigationPath()
    
    var onBackButtonPressed: (() -> Void)?
    
    private var previousPathCount: Int = 0
    
    private var cancellables = Set<AnyCancellable>()
    
    public init(path: NavigationPath = NavigationPath()) {
        self.path = path
        $path
            .sink { [weak self] newPath in
                guard let self = self else { return }
                if newPath.count < self.previousPathCount {
                    self.onBackButtonPressed?()
                }
                self.previousPathCount = newPath.count
            }
            .store(in: &cancellables)
    }

    public func navigateTo<Content: View>(view: Content) {
        let destination = NavigationDestination(view: view)
        path.append(destination)
    }

    public func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
}

#if DEBUG
struct RootView: View {
    @EnvironmentObject var pathManager: NavigationPathManager

    var body: some View {
        VStack(spacing: 20) {
            AppText("Root View", style: .title)
                .font(.largeTitle)

            AppButton("Go to Detail View") {
                pathManager.navigateTo(view: RootView().environmentObject(pathManager))
            }
        }
        .navigationTitle("Root View")
    }
}

#Preview {
    AppNavigationBar(rootView: RootView())
}
#endif
