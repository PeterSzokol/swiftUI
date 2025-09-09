//
//  DetailView.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 09..
//

import SwiftUI
import Core
import CoreUI

struct DetailView: View {
    let model: Detail
    
    var body: some View {
        VStack {
            AppText(model.title)
        }
        .navigationTitle("Detail View")
    }
}
