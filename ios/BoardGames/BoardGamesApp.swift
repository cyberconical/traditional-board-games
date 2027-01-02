import SwiftUI

@main
struct BoardGamesApp: App {
    var body: some Scene {
        WindowGroup {
            GamesView()
                // The web view makes room for the keyboard itself.
                .ignoresSafeArea(.keyboard)
                .background(Color(uiColor: .systemBackground))
        }
    }
}

struct GamesView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> GamesViewController { GamesViewController() }
    func updateUIViewController(_ controller: GamesViewController, context: Context) {}
}
