import SwiftUI

struct ContentView: View {
    @State private var coordinator = AppCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            DataEntryView(
                onContinue: coordinator.handleDataEntryCompleted,
                onBack: nil,
                onHome: coordinator.popToRoot
            )
            .navigationBarBackButtonHidden(true)
            .navigationDestination(for: AppRoute.self) { route in
                destination(for: route)
                    .navigationBarBackButtonHidden(true)
            }
        }
        .tint(Theme.Colors.brand)
    }

    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .locationPrompt:
            LocationPromptView(
                locationService: coordinator.locationService,
                onAuthorized: coordinator.handleLocationAuthorized,
                onBack: coordinator.popBack,
                onHome: coordinator.popToRoot
            )
        case .authentication:
            AuthenticationView(
                onNext: {},
                onBack: coordinator.popBack,
                onHome: coordinator.popToRoot
            )
        }
    }
}

#Preview {
    ContentView()
}
