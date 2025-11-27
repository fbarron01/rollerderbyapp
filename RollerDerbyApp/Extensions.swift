//
//  Extensions.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// Extensions.swift
// (Swift file)

import Foundation

extension Date {
    func iso8601String() -> String {
        ISO8601DateFormatter().string(from: self)
    }
}
