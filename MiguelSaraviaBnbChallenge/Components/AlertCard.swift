//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct AlertCard: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    var iconColor: Color = Theme.Colors.warning

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 64, weight: .bold))
                .foregroundStyle(iconColor)
                .padding(Theme.Spacing.md)
                .background(iconColor.opacity(0.12))
                .clipShape(Circle())

            Text(title)
                .font(Theme.Typography.heading)
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)

            if let subtitle {
                Text(subtitle)
                    .font(Theme.Typography.body)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(Theme.Spacing.xl)
        .background(Theme.Colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.lg))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
    }
}

#Preview {
    AlertCard(
        icon: "exclamationmark.triangle.fill",
        title: "Activa tu ubicación",
        subtitle: "Necesitamos tu permiso para continuar."
    )
    .padding()
    .background(Theme.Colors.background)
}
