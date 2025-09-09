//
//  SplashView.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 05..
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        VStack {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle())
                .scaleEffect(2)
            Text("Loading...")
                .font(.headline)
                .padding(.top, 20)
        }
    }
}
