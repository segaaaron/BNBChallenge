//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

struct ValidatedTextField: View {
    let title: String
    @Binding var text: String
    let validator: TextValidator
    var keyboard: UIKeyboardType = .default
    var textContentType: UITextContentType? = nil

    @State private var hasEdited = false
    @FocusState private var isFocused: Bool

    private var result: ValidationResult { validator.validate(text) }

    private var shouldShowError: Bool {
        guard hasEdited, !isFocused else { return false }
        return result.errorMessage != nil
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
            Text(title)
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textSecondary)

            TextField("", text: $text)
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textPrimary)
                .keyboardType(keyboard)
                .textContentType(textContentType)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.characters)
                .focused($isFocused)
                .submitLabel(.done)
                .onSubmit { isFocused = false }
                .padding(.horizontal, Theme.Spacing.md)
                .frame(height: 44)
                .background(Theme.Colors.inputBackground)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.sm))
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.Radius.sm)
                        .stroke(shouldShowError ? Theme.Colors.error : Theme.Colors.border,
                                lineWidth: 1)
                )
                .onChange(of: text) { _, newValue in
                    hasEdited = true
                    let sanitized = validator.sanitize(newValue)
                    if sanitized != newValue { text = sanitized }
                }
                .toolbar {
                    if isFocused {
                        ToolbarItemGroup(placement: .keyboard) {
                            Spacer()
                            Button("Listo") { isFocused = false }
                                .fontWeight(.semibold)
                                .foregroundStyle(Theme.Colors.brand)
                        }
                    }
                }

            if shouldShowError, let message = result.errorMessage {
                Text(message)
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.error)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: shouldShowError)
    }
}

#Preview {
    struct Wrapper: View {
        @State var text = ""
        var body: some View {
            ValidatedTextField(
                title: "Número de celular:",
                text: $text,
                validator: PhoneNumberValidator(),
                keyboard: .numberPad
            )
            .padding()
        }
    }
    return Wrapper()
}
