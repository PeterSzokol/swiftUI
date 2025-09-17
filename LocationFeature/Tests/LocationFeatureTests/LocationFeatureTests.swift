import SwiftUI
import Testing
import Core
@testable import LocationFeature

struct LocationFeatureTests {
    
    @MainActor
    @Test func saveLocationSuccess() async {
        var didCallback = false
        let view = EditableLocationView(
            testInfrastructure: Infrastructure(
                networking: MockNetworking(),
                analytics: MockAnalytics(),
                store: MockStore()),
            callback: {
                didCallback = true
            })
        #expect(didCallback == false)
        await view.didTapActionButton()
        #expect(view.locationName == "")
        #expect(didCallback == true)
    }
    
    @MainActor
    @Test func saveLocationFail() async {
        var didCallback = false
        let view = EditableLocationView(
            testInfrastructure: Infrastructure(
                networking: MockNetworking(response: .failure(GenericError.unknown)),
                analytics: MockAnalytics(),
                store: MockStore()),
            callback: {
                didCallback = true
            })
        #expect(didCallback == false)
        await view.didTapActionButton()
        #expect(view.locationName == "")
        #expect(didCallback == false)
    }
    
}
