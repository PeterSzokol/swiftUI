// The Swift Programming Language
// https://docs.swift.org/swift-book
import SwiftUI
import CoreUI
import Core
import SomeStorageFeature

public struct EditableLocationView: View {
    @EnvironmentObject var infrastructure: Infrastructure
    private var locationService: LocationService {
        LocationService(resolvedInfrastructure.networking)
    }
    
    private var resolvedInfrastructure: Infrastructure {
        testInfrastructure ?? infrastructure
    }
    
    @State var locationName: String = ""
    @State var latitude: String = ""
    @State var longitude: String = ""
    
    @State private var showAlert = false
    private let callback: () -> Void
    private let testInfrastructure: Infrastructure?
    
    public init(testInfrastructure: Infrastructure? = nil, callback: @escaping () -> Void) {
        self.callback = callback
        self.testInfrastructure = testInfrastructure
    }
    
    public var body: some View {
        ActionButtonView(
            content,
            title: "Save Location",
            action: { Task { await didTapActionButton() } }
        )
        .environmentObject(resolvedInfrastructure)
        .alert("Something went wrong", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        }
        .navigationTitle("Edit location")
        .onAppear() {
            infrastructure.analytics.logScreenView(screenName: "EditableLocationView", parameters: [:])
        }
    }
    
    func didTapActionButton() async {
        let result = await locationService.saveLocation()
        showAlert = !result
        if result {
            callback()
        }
    }
    
    private var content: some View {
        VStack(alignment: .leading, spacing: 15) {
            AppTextField("Location Name", textFieldHint: "Enter location name", text: $locationName)
            
            AppTextField("Latitude", textFieldHint: "Enter latitude", text: $latitude)
            
            AppTextField("Longitude", textFieldHint: "Enter longitude", text: $longitude)
            
            PlaceHolderView("Map/Current Location Placeholder")
            
            SomeStorageInfoView()
        }
    }
}

#Preview {
    let infrastructure = Infrastructure(
        networking: MockNetworking(),
        analytics: MockAnalytics(),
        store: MockStore())
    EditableLocationView(callback: {})
        .environmentObject(
            infrastructure)
        .environmentObject(SpecialValueService(infrastructure.store))
}
