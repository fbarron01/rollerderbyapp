//
//  Haptics.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// Haptics.swift
// (Swift file)
import Foundation
import UIKit

struct Haptics {
    static func notifySuccess() {
        let gen = UINotificationFeedbackGenerator()
        gen.notificationOccurred(.success)
    }
    static func notifyWarning() {
        let gen = UINotificationFeedbackGenerator()
        gen.notificationOccurred(.warning)
    }
    static func notifyError() {
        let gen = UINotificationFeedbackGenerator()
        gen.notificationOccurred(.error)
    }
    static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        let g = UIImpactFeedbackGenerator(style: style)
        g.impactOccurred()
    }
}
