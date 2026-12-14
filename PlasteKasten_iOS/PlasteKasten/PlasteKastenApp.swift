import SwiftUI

@main
struct PlasteKastenApp: App {
    @StateObject private var bluetooth = BluetoothController()

    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environmentObject(bluetooth)
                .preferredColorScheme(.dark)
        }
    }
}
