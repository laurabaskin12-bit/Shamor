//
//  ToggleShabbatFocus.swift
//  shamor
//
//  Created by Laura Baskin on 5/25/26.
//


import AppIntents

struct ToggleShabbatFocus: AppIntent {
    static var title: LocalizedStringResource = "Enable Shabbat Focus"
    
    func perform() async throws -> some IntentResult {
        // This is where you would call the Focus Configuration API
        // Apple requires this to be triggered by a user-initiated action
        return .result()
    }
}