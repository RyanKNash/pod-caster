import SwiftUI

@main
struct PodPlayerApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ContentUnavailableView("Library is empty", systemImage: "headphones")
                    .navigationTitle("Library")
            }
        }
    }
}
