//
//  ShamorManager.swift
//  shamor
//
//  Created by Laura Baskin on 5/25/26.
//


import Foundation
import FirebaseFirestore
import AppIntents

class ShamorManager: ObservableObject {
    private var db = Firestore.firestore()
    @Published var isShabbatActive: Bool = false
    
    // Logic to fetch user-defined settings from Firebase
    func fetchUserSettings(userId: String) {
        db.collection("users").document(userId).getDocument { (snapshot, error) in
            guard let data = snapshot?.data() else { return }
            
            // Logic to determine if currently in Shabbat or Detox window
            let startTime = data["startTime"] as? Date ?? Date()
            let endTime = data["endTime"] as? Date ?? Date()
            
            self.checkSchedule(start: startTime, end: endTime)
        }
    }
    
    private func checkSchedule(start: Date, end: Date) {
        let now = Date()
        self.isShabbatActive = (now >= start && now <= end)
    }
}