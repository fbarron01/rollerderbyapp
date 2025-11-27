//
//  PenaltyBoxTimerEngine.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

//
//  PenaltyBoxTimerEngine.swift
//

import Foundation
import Combine

class PenaltyBoxTimerEngine: ObservableObject {
    @Published var tick: Int = 0

    private var timer: AnyCancellable?

    init() {
        // A stable 1-second timer that never stops
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick += 1
            }
    }
}
