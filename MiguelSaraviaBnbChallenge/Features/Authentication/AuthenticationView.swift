//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct AuthenticationView: View {
    var onNext: () -> Void
    var onBack: (() -> Void)? = nil
    var onHome: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 0) {
            AppHeader(title: "Autenticación", onBack: onBack, onHome: onHome)

            StepIndicator(currentStep: 2, totalSteps: 2, title: "Autenticación")

            Spacer(minLength: 0)

            VStack(spacing: Theme.Spacing.lg) {
                HStack(spacing: Theme.Spacing.xl) {
                    FaceAvatar(state: .allowed)
                    FaceAvatar(state: .blocked)
                }

                Text("Antes de comenzar con la prueba de reconocimiento, elimina cualquier accesorio en tu rostro.")
                    .font(Theme.Typography.body)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Theme.Spacing.lg)
            }

            Spacer(minLength: 0)

            PrimaryButton(title: "Siguiente", action: onNext)
                .padding(Theme.Spacing.md)
        }
        .background(Theme.Colors.background)
    }
}

private struct FaceAvatar: View {
    enum State { case allowed, blocked }

    let state: State

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Circle()
                .fill(Theme.Colors.brandTint)
                .frame(width: 120, height: 120)
                .overlay(
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 90))
                        .foregroundStyle(Theme.Colors.brand)
                        .clipShape(Circle())
                )

            Image(systemName: state == .allowed ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 28))
                .foregroundStyle(state == .allowed ? Theme.Colors.brand : Theme.Colors.error)
                .background(Circle().fill(.white))
                .offset(x: 4, y: -4)
        }
    }
}

#Preview {
    AuthenticationView(onNext: {}, onBack: {}, onHome: {})
}
