//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import Foundation
import Observation

struct UserRegistrationData: Equatable {
    let phone: String
    let cardNumber: String
    let complement: String?
}

@Observable
@MainActor

final class DataEntryViewModel {
    var phone: String = ""
    var cardNumber: String = ""
    var complement: String = ""

    let phoneValidator: any TextValidator
    let cardValidator: any TextValidator
    let complementValidator: any TextValidator

    init(phoneValidator: any TextValidator = PhoneNumberValidator(),
         cardValidator: any TextValidator = CardNumberValidator(),
         complementValidator: any TextValidator = ComplementValidator()) {
        self.phoneValidator = phoneValidator
        self.cardValidator = cardValidator
        self.complementValidator = complementValidator
    }

    var isFormValid: Bool {
        phoneValidator.validate(phone).isValid &&
        cardValidator.validate(cardNumber).isValid &&
        complementValidator.validate(complement).isValid
    }

    func snapshot() -> UserRegistrationData {
        UserRegistrationData(
            phone: phone,
            cardNumber: cardNumber,
            complement: complement.isEmpty ? nil : complement
        )
    }
}
