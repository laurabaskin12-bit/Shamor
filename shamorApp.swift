//
//  shamorApp.swift
//  shamor
//
//  Created by Laura Baskin on 5/25/26.
//

import SwiftUI
import FirebaseCore // 1. Add this import

@main
struct shamorApp: App {
    // 2. Add this initializer
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
