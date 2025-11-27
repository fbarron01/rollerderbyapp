//
//  RollerDerbyAppApp.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// RollerDerbyApp.swift
// (Swift file)

import SwiftUI

@main
struct RollerDerbyAppApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    @StateObject private var parseAuth = ParseAuthService.shared
    @StateObject private var ably = AblyService.shared
    @StateObject private var gameSync = GameSyncService.shared
    @StateObject private var timerEngine = TimerEngine.shared
    @StateObject private var penaltyBoxTimer = PenaltyBoxTimerEngine()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(parseAuth)
                .environmentObject(ably)
                .environmentObject(gameSync)
                .environmentObject(timerEngine)
                .environmentObject(penaltyBoxTimer)
                .onAppear {
                    _ = ably
                    _ = gameSync
                }
        }
    }
}
