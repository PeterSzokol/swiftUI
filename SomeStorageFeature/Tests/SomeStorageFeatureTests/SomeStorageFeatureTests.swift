import Testing
@testable import SomeStorageFeature

struct SomeStorageTests {
    @MainActor
    @Test func saveLocationSuccess() async throws {
        let view = SomeStorageInfoView()
        view.didTapChangeSpecialValue()
        #expect(view.showModal == true)
    }
}
