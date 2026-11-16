//
//  LearnTodayTheme.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import SwiftUI

enum LearnTodayTheme {

    // MARK: - Primary Colors

    static let navy = adaptive(
        light: "243B53",
        dark: "DCE8EF"
    )

    static let blue = adaptive(
        light: "527D9B",
        dark: "91B9D1"
    )

    static let green = adaptive(
        light: "527F69",
        dark: "91BFA3"
    )

    // MARK: - Background Colors

    static let background = adaptive(
        light: "F5F7F8",
        dark: "171D22"
    )

    static let cardBackground = adaptive(
        light: "FFFFFF",
        dark: "252E35"
    )

    // MARK: - Text Colors

    static let primaryText = adaptive(
        light: "243B53",
        dark: "EDF2F5"
    )

    static let secondaryText = adaptive(
        light: "526477",
        dark: "B5C2CB"
    )

    static let mutedText = adaptive(
        light: "718096",
        dark: "8999A5"
    )

    // MARK: - Accent Colors

    static let lightGreen = adaptive(
        light: "A8CDBB",
        dark: "527F69"
    )

    static let yellow = adaptive(
        light: "987322",
        dark: "E4C477"
    )

    static let coral = adaptive(
        light: "B85F55",
        dark: "E18C83"
    )

    // MARK: - UI Colors

    static let divider = adaptive(
        light: "E2E8ED",
        dark: "39454E"
    )

    // MARK: - Feedback Colors

    static let success = adaptive(
        light: "527F69",
        dark: "91BFA3"
    )

    static let incorrect = adaptive(
        light: "B85F55",
        dark: "E18C83"
    )

    // MARK: - Adaptive Color Helper

    private static func adaptive(
        light: String,
        dark: String
    ) -> Color {
        Color(
            uiColor: UIColor { traits in
                let hex = traits.userInterfaceStyle == .dark
                    ? dark
                    : light

                return UIColor(hex: hex)
            }
        )
    }
}

extension UIColor {

    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(
            in: CharacterSet.alphanumerics.inverted
        )

        let value = UInt64(hex, radix: 16) ?? 0

        self.init(
            red: CGFloat((value >> 16) & 0xFF) / 255,
            green: CGFloat((value >> 8) & 0xFF) / 255,
            blue: CGFloat(value & 0xFF) / 255,
            alpha: 1
        )
    }
}
