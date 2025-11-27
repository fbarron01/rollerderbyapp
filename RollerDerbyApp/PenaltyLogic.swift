//
//  PenaltyLogic.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// PenaltyLogic.swift
// (Swift file)

import Foundation

// helper that applies the jammer concurrency rule described:
// When a jammer A is serving and a jammer B later enters the box, A is released and B serves the time A already served.
extension GameState {
    mutating func applyJammerConcurrencyRule(enteringSlotIndex: Int, standardDuration: Int = 30) {
        guard enteringSlotIndex >= 0 && enteringSlotIndex < slots.count else { return }
        let entering = slots[enteringSlotIndex]
        guard entering.active && entering.isJammer else { return }

        if let otherIndex = slots.firstIndex(where: { $0.id != enteringSlotIndex && $0.active && $0.isJammer }) {
            let other = slots[otherIndex]
            let servedByOther = max(0, standardDuration - other.remainingSeconds)
            // set entering to served amount
            slots[enteringSlotIndex].remainingSeconds = servedByOther
            // release the other
            slots[otherIndex] = SlotState(id: otherIndex)
        }
    }
}
