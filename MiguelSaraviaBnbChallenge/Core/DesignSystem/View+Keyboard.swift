//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI
import UIKit

extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
}
