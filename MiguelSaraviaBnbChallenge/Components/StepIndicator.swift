//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct StepIndicator: View {
    let currentStep: Int
    let totalSteps: Int
    let title: String

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            HStack(spacing: 6) {
                ForEach(0..<totalSteps, id: \.self) { index in
                    Capsule()
                        .fill(index < currentStep ? Theme.Colors.brand : Color.gray.opacity(0.25))
                        .frame(width: 28, height: 5)
                }
            }

            Text("Paso \(currentStep)")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)

            Text(title)
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.brand)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.lg)
    }
}

#Preview {
    StepIndicator(currentStep: 1, totalSteps: 2, title: "Ingresa tus datos")
}
