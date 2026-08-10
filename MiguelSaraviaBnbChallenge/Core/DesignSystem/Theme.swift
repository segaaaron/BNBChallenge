//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import SwiftUI

enum Theme {
    enum Colors {
        static let brand = Color(red: 46 / 255, green: 175 / 255, blue: 105 / 255)
        static let brandDark = Color(red: 30 / 255, green: 130 / 255, blue: 80 / 255)
        static let brandTint = Color(red: 46 / 255, green: 175 / 255, blue: 105 / 255).opacity(0.12)

        static let background = Color(red: 0.95, green: 0.96, blue: 0.97)
        static let cardBackground = Color.white
        static let inputBackground = Color(red: 0.96, green: 0.96, blue: 0.97)

        static let textPrimary = Color(red: 0.10, green: 0.10, blue: 0.12)
        static let textSecondary = Color(red: 0.45, green: 0.47, blue: 0.50)
        static let placeholder = Color(red: 0.65, green: 0.65, blue: 0.68)

        static let warning = Color(red: 1.0, green: 0.75, blue: 0.10)
        static let error = Color(red: 0.85, green: 0.20, blue: 0.20)
        static let border = Color(red: 0.90, green: 0.90, blue: 0.92)
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }

    enum Radius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let pill: CGFloat = 999
    }

    enum Typography {
        static let title = Font.system(size: 22, weight: .bold, design: .rounded)
        static let heading = Font.system(size: 18, weight: .semibold, design: .rounded)
        static let body = Font.system(size: 15, weight: .regular)
        static let caption = Font.system(size: 12, weight: .regular)
        static let button = Font.system(size: 16, weight: .semibold, design: .rounded)
    }
}
