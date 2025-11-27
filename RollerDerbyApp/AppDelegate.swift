//
//  AppDelegate.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

import Foundation
// AppDelegate.swift
// (Swift file)

import UIKit
import ParseSwift

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        // Initialize Parse (Back4App)
        ParseConfigService.initialize()
        return true
    }
}
