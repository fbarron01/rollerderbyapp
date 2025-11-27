//
//  ParseObjects.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// ParseObjects.swift
// (Swift file)

import Foundation
import ParseSwift

struct PlayerParse: ParseObject {
    var originalData: Data?
    

    // Required
    var objectId: String?
    var createdAt: Date?
    var updatedAt: Date?
    var ACL: ParseACL?

    // Custom fields
    var gameId: String?
    var name: String?
    var number: String?
    var teamColor: String?

    init() {}
}

struct PenaltyParse: ParseObject {
    var originalData: Data?
    

    var objectId: String?
    var createdAt: Date?
    var updatedAt: Date?
    var ACL: ParseACL?

    var playerId: String?
    var playerName: String?
    var penaltyType: String?
    var jamNumber: Int?
    var timeServedSeconds: Int?
    var gameId: String?

    init() {}
}

struct GameParse: ParseObject {
    var originalData: Data?
    

    var objectId: String?
    var createdAt: Date?
    var updatedAt: Date?
    var ACL: ParseACL?

    var gameId: String?
    var payload: String?   // JSON of full GameState

    init() {}
}
