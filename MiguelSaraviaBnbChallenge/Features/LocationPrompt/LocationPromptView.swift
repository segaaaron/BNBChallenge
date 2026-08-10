//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct LocationPromptView: View {
    @State private var viewModel: LocationPromptViewModel
    @Environment(\.scenePhase) private var scenePhase
    let onAuthorized: () -> Void
    var onBack: (() -> Void)? = nil
    var onHome: (() -> Void)? = nil

    init(locationService: LocationServiceProtocol,
         onAuthorized: @escaping () -> Void,
         onBack: (() -> Void)? = nil,
         onHome: (() -> Void)? = nil) {
        _viewModel = State(initialValue: LocationPromptViewModel(locationService: locationService))
        self.onAuthorized = onAuthorized
        self.onBack = onBack
        self.onHome = onHome
    }

    var body: some View {
        VStack(spacing: 0) {
            AppHeader(title: "Información", onBack: onBack, onHome: onHome)

            Spacer()

            AlertCard(
                icon: "exclamationmark.triangle.fill",
                title: viewModel.title,
                subtitle: viewModel.subtitle,
                iconColor: Theme.Colors.warning
            )
            .padding(.horizontal, Theme.Spacing.lg)

            Spacer()

            PrimaryButton(
                title: viewModel.primaryActionTitle,
                isEnabled: true,
                isLoading: viewModel.isRequesting
            ) {
                handlePrimaryAction()
            }
            .padding(Theme.Spacing.md)
        }
        .background(Theme.Colors.background)
        .task {
            if viewModel.isAuthorized { onAuthorized() }
        }
        .onChange(of: scenePhase) { _, newPhase in
            guard newPhase == .active else { return }
            viewModel.refreshStatus()
            if viewModel.isAuthorized { onAuthorized() }
        }
    }

    private func handlePrimaryAction() {
        if viewModel.isBlocked {
            viewModel.openSettings()
            return
        }
        Task {
            let granted = await viewModel.requestPermission()
            if granted { onAuthorized() }
        }
    }
}

#Preview("Not determined") {
    LocationPromptView(
        locationService: MockLocationService(status: .notDetermined, nextResponse: .authorized),
        onAuthorized: {},
        onBack: {},
        onHome: {}
    )
}

#Preview("Denied") {
    LocationPromptView(
        locationService: MockLocationService(status: .denied, nextResponse: .denied),
        onAuthorized: {},
        onBack: {},
        onHome: {}
    )
}
