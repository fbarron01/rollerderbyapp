//
//  TimerEngine.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// TimerEngine.swift
// (Swift file)

import Foundation

final class TimerEngine: ObservableObject {
    static let shared = TimerEngine()

    private var timer: Timer?
    @Published var running: Bool = false

    private let sync = GameSyncService.shared

    private init() {}

    func start() {
        guard timer == nil else { return }
        running = true
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(tick), userInfo: nil, repeats: true)
        RunLoop.current.add(timer!, forMode: .common)
    }

    func stop() {
        timer?.invalidate()
        timer = nil
        running = false
    }

    @objc private func tick() {
        sync.tickOneSecond()
    }

    func startJam() {
        sync.startJam()
        start()
    }

    func pauseJam() {
        sync.pauseJam()
        // keep timer running to continue decrementing boxes (depending on rules)
    }

    func resetJam() {
        sync.resetJam()
    }
}
