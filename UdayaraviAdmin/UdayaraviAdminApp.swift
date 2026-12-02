import SwiftUI

@main
struct UdayaraviAdminApp: App {
    @StateObject private var api = AdminApiService()

    var body: some Scene {
        WindowGroup {
            AdminNavigationView()
                .environmentObject(api)
        }
    }
}
