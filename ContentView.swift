import SwiftUI

// 1. The Manager (The "Brain")

    
    @Published var isShabbatActive: Bool = false
    @Published var statusMessage: String = "Monitoring..."

    func checkStatus(detoxStart: Date?, detoxEnd: Date?) {
        let now = Date()
        if let start = detoxStart, let end = detoxEnd, now >= start && now <= end {
            self.isShabbatActive = true
            self.statusMessage = "Detox Mode Active"
            return
        }
        
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: now)
        if weekday == 6 || weekday == 7 {
            self.isShabbatActive = true
            self.statusMessage = "Shabbat Mode Active"
        } else {
            self.isShabbatActive = false
            self.statusMessage = "Shamor is Standby"
        }

}

// 2. The View (The "Look")
struct ContentView: View {
    @StateObject private var manager = ShamorManager()
    @State private var detoxStart = Date()
    @State private var detoxEnd = Date().addingTimeInterval(3600)
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Shamor")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .padding(.top, 20)
                    
                    // Status Card
                    VStack {
                        Text(manager.statusMessage)
                            .font(.headline)
                        Circle()
                            .fill(manager.isShabbatActive ? Color.green : Color.gray)
                            .frame(width: 20, height: 20)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                    // Detox Controls
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Custom Detox Range").font(.subheadline).bold()
                        DatePicker("Start", selection: $detoxStart)
                        DatePicker("End", selection: $detoxEnd)
                        
                        Button("Apply Detox") {
                            manager.checkStatus(detoxStart: detoxStart, detoxEnd: detoxEnd)
                        }
                        .buttonStyle(.borderedProminent)
                        .frame(maxWidth: .infinity)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(15)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                }
            }
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    ContentView()
}
