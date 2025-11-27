//
//  Models.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// Models.swift
// (Swift file)

import Foundation

// Local models used by UI and sync

struct PlayerModel: Identifiable, Hashable, Codable {
    var id: String = UUID().uuidString
    var name: String
    var number: String
    var teamColor: String
}


struct PenaltyModel: Identifiable, Codable, Equatable {
    var id: String = UUID().uuidString
    var playerId: String
    var playerName: String
    var penaltyType: String
    var jamNumber: Int
    var timeServedSeconds: Int = 0
    var timestamp: Date = Date()
}

struct SlotState: Identifiable, Codable, Equatable {
    var id: Int // 0..2
    var playerId: String? = nil
    var playerName: String? = nil
    var remainingSeconds: Int = 0
    var active: Bool = false
    var isJammer: Bool = false
}

struct GameState: Codable {
    var gameId: String
    var jamSecondsLeft: Int = 120
    var jamActive: Bool = false
    var jamNumber: Int = 1

    var slots: [SlotState] = (0..<3).map { SlotState(id: $0) }
    var penalties: [PenaltyModel] = []
    var players: [PlayerModel] = []

    var stateUpdatedAt: Date = Date()

    init(gameId: String) {
        self.gameId = gameId
        self.slots = (0..<3).map { SlotState(id: $0) }
    }
}
