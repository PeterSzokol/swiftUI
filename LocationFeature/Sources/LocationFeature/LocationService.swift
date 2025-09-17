//
//  LocationService.swift
//  LocationFeature
//
//  Created by Peter Karoly Szokol on 2025. 09. 10..
//

import Core
import Foundation

class LocationService {
    let networkService: Networking
    
    init(_ networkService: Networking) {
        self.networkService = networkService
    }
    
    @MainActor
    func saveLocation() async -> Bool {
        let result = await networkService.request(URL(string: "http://asd.com")!)
        switch result {
        case .success:
            return true
        case .failure(_):
            return false
        }
    }
}
