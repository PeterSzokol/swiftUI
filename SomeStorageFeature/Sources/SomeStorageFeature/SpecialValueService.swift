//
//  SpecialValueService.swift
//  SomeStorageFeature
//
//  Created by Peter Karoly Szokol on 2025. 09. 16..
//

import Core
import Foundation
import Combine

public class SpecialValueService: ObservableObject {
    let store: Store
    @Published var specialValue: Bool = false
    private var cancellable: AnyCancellable?

    public init(_ store: Store) {
        self.store = store
        
        self.cancellable = $specialValue
            .dropFirst()
            .sink { [weak self] newValue in
                self?.persistSpecialValue(newValue)
            }
    }

    @MainActor
    public func loadSpecialValue() async {
        specialValue = store.get(Bool.self, forKey: "specialValue") ?? false
    }

    func persistSpecialValue(_ value: Bool) {
        try? store.save(value, forKey: "specialValue")
    }
    
    deinit {
        cancellable?.cancel()
    }
}
