//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct DataEntryView: View {
    @State private var viewModel = DataEntryViewModel()

    let onContinue: (UserRegistrationData) -> Void
    var onBack: (() -> Void)? = nil
    var onHome: (() -> Void)? = nil

    var body: some View {
        @Bindable var vm = viewModel

        VStack(spacing: 0) {
            AppHeader(title: "Información", onBack: onBack, onHome: onHome)

            ScrollView {
                VStack(spacing: Theme.Spacing.md) {
                    StepIndicator(currentStep: 1, totalSteps: 2, title: "Ingresa tus datos")

                    VStack(spacing: Theme.Spacing.md) {
                        ValidatedTextField(
                            title: "Número de celular:",
                            text: $vm.phone,
                            validator: vm.phoneValidator,
                            keyboard: .numberPad,
                            textContentType: .telephoneNumber
                        )
                        ValidatedTextField(
                            title: "Número de carnet:",
                            text: $vm.cardNumber,
                            validator: vm.cardValidator,
                            keyboard: .numberPad
                        )
                        ValidatedTextField(
                            title: "Complemento (opcional):",
                            text: $vm.complement,
                            validator: vm.complementValidator,
                            keyboard: .asciiCapable
                        )
                    }
                    .padding(Theme.Spacing.md)
                    .background(Theme.Colors.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.md))
                }
                .padding(Theme.Spacing.md)
            }
            .scrollDismissesKeyboard(.interactively)
            .contentShape(Rectangle())
            .onTapGesture { hideKeyboard() }

            PrimaryButton(title: "Continuar", isEnabled: viewModel.isFormValid) {
                onContinue(viewModel.snapshot())
            }
            .padding(Theme.Spacing.md)
        }
        .background(Theme.Colors.background)
    }
}

#Preview {
    DataEntryView(onContinue: { _ in }, onBack: {}, onHome: {})
}
