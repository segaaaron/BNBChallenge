//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import Foundation

enum ValidationResult: Equatable {
    case valid
    case empty
    case invalid(reason: String)

    var isValid: Bool { self == .valid }

    var errorMessage: String? {
        if case .invalid(let reason) = self { return reason }
        return nil
    }
}

protocol TextValidator {
    var maxLength: Int { get }
    var isRequired: Bool { get }
    func sanitize(_ input: String) -> String
    func validate(_ input: String) -> ValidationResult
}

// MARK: - Concrete validators

struct PhoneNumberValidator: TextValidator {
    let maxLength = 8
    let isRequired = true

    func sanitize(_ input: String) -> String {
        String(input.filter(\.isNumber).prefix(maxLength))
    }

    func validate(_ input: String) -> ValidationResult {
        guard !input.isEmpty else { return .empty }
        guard input.allSatisfy(\.isNumber) else {
            return .invalid(reason: "Solo se permiten números")
        }
        guard input.count == maxLength else {
            return .invalid(reason: "Debe tener \(maxLength) dígitos")
        }
        return .valid
    }
}

struct CardNumberValidator: TextValidator {
    let maxLength = 10
    let isRequired = true

    func sanitize(_ input: String) -> String {
        String(input.filter(\.isNumber).prefix(maxLength))
    }

    func validate(_ input: String) -> ValidationResult {
        guard !input.isEmpty else { return .empty }
        guard input.allSatisfy(\.isNumber) else {
            return .invalid(reason: "Solo se permiten números")
        }
        guard input.count == maxLength else {
            return .invalid(reason: "Debe tener \(maxLength) dígitos")
        }
        return .valid
    }
}

struct ComplementValidator: TextValidator {
    let maxLength = 2
    let isRequired = false

    private static let allowed = CharacterSet.alphanumerics

    func sanitize(_ input: String) -> String {
        let filtered = input.unicodeScalars.filter { Self.allowed.contains($0) }
        return String(String.UnicodeScalarView(filtered.prefix(maxLength)))
    }

    func validate(_ input: String) -> ValidationResult {
        guard !input.isEmpty else { return .valid }
        guard input.unicodeScalars.allSatisfy(Self.allowed.contains) else {
            return .invalid(reason: "Sin caracteres especiales")
        }
        guard input.count <= maxLength else {
            return .invalid(reason: "Máximo \(maxLength) caracteres")
        }
        return .valid
    }
}
