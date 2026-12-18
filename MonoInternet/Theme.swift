import SwiftUI

extension Color {
    init(hex: UInt32) {
        self.init(.sRGB,
                  red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255,
                  opacity: 1)
    }
    // Black + yellow theme (matches the Android user app)
    static let monoBg        = Color(hex: 0x0A0A0C)
    static let monoCard      = Color(hex: 0x121216)
    static let monoBar       = Color(hex: 0x16161B)
    static let monoBorder    = Color(hex: 0x26262E)
    static let monoMuted     = Color(hex: 0x8A8F9A)
    static let monoGreen     = Color(hex: 0x22C55E)
    static let monoYellow    = Color(hex: 0xFFC107)
    static let monoRed       = Color(hex: 0xFF4D4D)
    static let monoIdle      = Color(hex: 0x475569)
    static let monoAccent    = Color(hex: 0xFFC107)   // brand yellow
    static let monoAccent2   = Color(hex: 0xFFDA4D)   // light yellow
    static let monoAccentDk  = Color(hex: 0xFF8F00)   // deep amber
    static let monoOnAccent  = Color(hex: 0x14110A)   // dark text on yellow
    static let monoTrack     = Color(hex: 0x1C1C22)
}
