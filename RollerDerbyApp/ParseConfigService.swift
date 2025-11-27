//
//  ParseConfigService.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// ParseConfigService.swift
// (Swift file)
import Foundation
import ParseSwift

struct ParseConfigService {
    static func initialize() {
        ParseSwift.initialize(
            applicationId: "fllDfmhuoNt2jOs2CD8Gd6jShGQMb2HfGXWAGPZ0",
            clientKey: "yckqaPHP0puxAb2sloITWnIUvSX4HXbTae0g42za",
            serverURL: URL(string: "https://parseapi.back4app.com")!
        )

        // Logging: ParseSwift removed setLogLevel
        // Use this instead if needed:
        // ParseSwift.configuration.isTesting = true
    }
}

