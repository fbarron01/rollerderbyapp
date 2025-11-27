//
//  JamTimerView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// JamTimerView.swift
// (SwiftUI file)

import SwiftUI

struct JamTimerView: View {
    @EnvironmentObject var gameSync: GameSyncService
    @EnvironmentObject var timerEngine: TimerEngine

    var body: some View {
        VStack(spacing: 20) {
            Text("Jam \(gameSync.gameState.jamNumber)").font(.title2)
            Text(timeString(gameSync.gameState.jamSecondsLeft))
                .font(.system(size: 64, weight: .bold, design: .monospaced))
                .padding()

            HStack(spacing: 12) {
                Button("Start") {
                    timerEngine.startJam()
                }
                .buttonStyle(.borderedProminent)

                Button("Pause") {
                    timerEngine.pauseJam()
                }
                .buttonStyle(.bordered)

                Button("Reset") {
                    gameSync.resetJam()
                }
                .buttonStyle(.bordered)
            }

            Button("Next Jam") {
                gameSync.nextJam()
            }.padding(.top)

            Spacer()
        }
        .padding()
        .navigationTitle("Jam Timer")
    }

    func timeString(_ seconds: Int) -> String {
        String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }
}
