//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct AppHeader: View {
    let title: String
    var onBack: (() -> Void)?
    var onHome: (() -> Void)?

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            leadingButton
            Spacer()
            Text(title)
                .font(Theme.Typography.heading)
                .foregroundStyle(.white)
            Spacer()
            trailingButton
        }
        .padding(.horizontal, Theme.Spacing.md)
        .frame(height: 56)
        .frame(maxWidth: .infinity)
        .background(Theme.Colors.brand)
    }

    @ViewBuilder
    private var leadingButton: some View {
        if let onBack {
            Button(action: onBack) {
                Image(systemName: "arrow.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
            }
            .accessibilityLabel("Volver")
        } else {
            Color.clear.frame(width: 32, height: 32)
        }
    }

    @ViewBuilder
    private var trailingButton: some View {
        if let onHome {
            Button(action: onHome) {
                Image(systemName: "house.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
            }
            .accessibilityLabel("Inicio")
        } else {
            Color.clear.frame(width: 32, height: 32)
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        AppHeader(title: "Información", onBack: {}, onHome: {})
        AppHeader(title: "Autenticación", onHome: {})
        Spacer()
    }
}
