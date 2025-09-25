//
//  DDPView.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 23..
//

import Core
import CoreUI
import Combine
import SwiftUI

enum ViewStructureElement {
    case text(String)
    case button(String, action: ()->Void)
    case vstack([ViewStructureElement], hasPadding: Bool)
    case viewStructure(any ViewStructure, hasPadding: Bool)
}

protocol ViewStructure: ObservableObject {
    var viewStructureElement: ViewStructureElement { get }
    var showModal: Bool { get set }
    var makeModalView: () -> any View { get set }
}

final class AnyViewStructure: ObservableObject {
    private let _viewStructureElement: () -> ViewStructureElement
    private let _getShowModal: () -> Bool
    private let _setShowModal: (Bool) -> Void
    private var cancellables: Set<AnyCancellable> = []

    @Published var showModal: Bool
    
    @Published var makeModalView: () -> any View

    init<T: ViewStructure>(_ wrapped: T) {
        self._viewStructureElement = { wrapped.viewStructureElement }
        self._getShowModal = { wrapped.showModal }
        self._setShowModal = { wrapped.showModal = $0 }

        self.showModal = wrapped.showModal
        self.makeModalView = wrapped.makeModalView
        
        wrapped
            .objectWillChange
            .sink { [weak self, weak wrapped] _ in
                guard let self = self, let wrapped = wrapped else { return }
                Task { @MainActor in
                    self.showModal = wrapped.showModal
                    self.makeModalView = wrapped.makeModalView
                }
            }
            .store(in: &cancellables)
    }

    var viewStructureElement: ViewStructureElement {
        _viewStructureElement()
    }
}

struct DDPView: View {
    @EnvironmentObject var infrastructure: Infrastructure
    @ObservedObject var viewModel: AnyViewStructure

    var body: some View {
        AnyView(buildView(from: viewModel.viewStructureElement))
            .modalFlow(
                isPresented: $viewModel.showModal,
                analytics: infrastructure.analytics,
                modalName: "EditableLocationView",
                modalView: { _ in AnyView(viewModel.makeModalView())})
    }

    @ViewBuilder
    func buildView(from element: ViewStructureElement) -> any View {
        switch element {
        case .text(let content):
            AppText(content)
        case .button(let title, let action):
            AppButton(title, action: action)
        case .viewStructure(let viewStructure, let hasPadding):
            DDPView(viewModel: AnyViewStructure(viewStructure))
                .padding(hasPadding ? 15 : 0)
        case .vstack(let elements, let hasPadding):
            VStack {
                ForEach(Array(elements.enumerated()), id: \.offset) { _, element in
                    AnyView(buildView(from: element))
                }
            }.padding(hasPadding ? 15 : 0)
        }
    }
}

#Preview {
    DDPView(viewModel: AnyViewStructure(ExampleDDPViewModel()))
        .environmentObject(
            Infrastructure(
                networking: MockNetworking(),
                analytics: MockAnalytics(),
                store: MockStore()))
}

final class ExampleDDPViewModel: ViewStructure {
    @Published var showModal: Bool = false
    @Published var makeModalView: () -> any View = { EmptyView() }
    
    var viewStructureElement: ViewStructureElement = .vstack([
        .text("Welcome to Data-Driven SwiftUI!"),
        .viewStructure(ExampleDDPViewModel2(), hasPadding: true),
        .vstack([
            .text("Nested Text Inside Container, but no padding. Two lines btw")
        ], hasPadding: false)
    ], hasPadding: true)
}

fileprivate final class ExampleDDPViewModel2: ViewStructure {
    @Published var showModal: Bool = false
    @Published var makeModalView: () -> any View = { EmptyView() }
    
    var viewStructureElement: ViewStructureElement {.vstack([
        .text("this is a nested viewstructure!"),
        .button("Press me!") { [weak self] in
            self?.didPress()
        }
    ], hasPadding: false)}
    
    func didPress() {
        makeModalView = { Text("Hello World!") }
        showModal = true
    }
}

fileprivate final class ExampleDDPViewModel3: ViewStructure {
    @Published var showModal: Bool = false
    @Published var makeModalView: () -> any View = { EmptyView() }
    
    var viewStructureElement: ViewStructureElement {.vstack([
        .text("just"),
        .text("a bunch"),
        .text("of"),
        .text("text")
    ], hasPadding: false)}
    
    func didPress() {
        showModal = true
    }
}
