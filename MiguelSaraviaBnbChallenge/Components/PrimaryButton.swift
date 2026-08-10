//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isEnabled: Bool = true
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Text(title)
                    .opacity(isLoading ? 0 : 1)
                if isLoading {
                    ProgressView()
                        .tint(.white)
                }
            }
            .font(Theme.Typography.button)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(isEnabled ? Theme.Colors.brand : Theme.Colors.brand.opacity(0.4))
            .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.md))
        }
        .disabled(!isEnabled || isLoading)
        .animation(.easeInOut(duration: 0.15), value: isEnabled)
    }
}

struct SecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(Theme.Typography.button)
                .foregroundStyle(Theme.Colors.brand)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(Theme.Colors.brandTint)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.md))
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        PrimaryButton(title: "Continuar") {}
        PrimaryButton(title: "Deshabilitado", isEnabled: false) {}
        PrimaryButton(title: "Cargando", isLoading: true) {}
        SecondaryButton(title: "Abrir Ajustes") {}
    }
    .padding()
}
