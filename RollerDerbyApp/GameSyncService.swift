//
//  GameSyncService.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

//
//  GameSyncService.swift
//  RollerDerbyApp
//

//
//  GameSyncService.swift
//

//
//  GameSyncService.swift
//

import Foundation
import ParseSwift
import Combine

final class GameSyncService: ObservableObject {
    static let shared = GameSyncService()

    @Published var gameState: GameState

    private init() {
        self.gameState = GameState(gameId: "default_game")
        // optional: preload players for default game
        Task {
            await loadPlayersFromParse()
        }
    }

    // MARK: - Game Management

    func initGame(gameId: String) {
        gameState = GameState(gameId: gameId)
        Task {
            await loadPlayersFromParse()
        }
    }

    // MARK: - Player Management (local + Parse)

    func addPlayer(_ player: PlayerModel) {
        var p = player
        if p.id.isEmpty {
            p.id = UUID().uuidString
        }

        // update local state
        gameState.players.append(p)
        gameState.stateUpdatedAt = Date()

        // save to Parse in the background
        Task {
            await savePlayerToParse(p)
        }
    }

    func removePlayer(id: String) {
        gameState.players.removeAll { $0.id == id }
        gameState.stateUpdatedAt = Date()

        Task {
            await deletePlayerFromParse(id: id)
        }
    }

    // MARK: - Parse: Save Player

    func savePlayerToParse(_ player: PlayerModel) async {
        var obj = PlayerParse()
        obj.objectId = player.id              // use local ID as Parse ID
        obj.gameId = gameState.gameId
        obj.name = player.name
        obj.number = player.number
        obj.teamColor = player.teamColor

        do {
            _ = try await obj.save()
            print("✅ Saved player to Parse: \(player.name)")
        } catch {
            print("❌ Failed to save player: \(error)")
        }
    }

    // MARK: - Parse: Load Players

    func loadPlayersFromParse() async {
        let query = PlayerParse.query("gameId" == gameState.gameId)

        do {
            let results = try await query.find()

            let mapped: [PlayerModel] = results.map { obj in
                PlayerModel(
                    id: obj.objectId ?? UUID().uuidString,
                    name: obj.name ?? "Unknown",
                    number: obj.number ?? "0",
                    teamColor: obj.teamColor ?? "white"
                )
            }

            DispatchQueue.main.async {
                self.gameState.players = mapped
                self.gameState.stateUpdatedAt = Date()
            }

            print("📥 Loaded \(mapped.count) players from Parse for game \(self.gameState.gameId)")
        } catch {
            print("❌ Failed to load players: \(error)")
        }
    }

    // MARK: - Parse: Delete Player

    func deletePlayerFromParse(id: String) async {
        let query = PlayerParse.query("objectId" == id)

        do {
            let obj = try await query.first()   // in v4 this is non-optional
            try await obj.delete()
            print("🗑 Deleted player from Parse")
        } catch {
            print("❌ Failed to delete player: \(error)")
        }
    }

    // MARK: - Jam Timer Helpers

    func startJam() {
        gameState.jamActive = true
        gameState.stateUpdatedAt = Date()
    }

    func pauseJam() {
        gameState.jamActive = false
        gameState.stateUpdatedAt = Date()
    }

    func resetJam() {
        gameState.jamActive = false
        gameState.jamSecondsLeft = 120
        gameState.stateUpdatedAt = Date()
    }

    func nextJam() {
        gameState.jamNumber += 1
        gameState.jamSecondsLeft = 120
        gameState.jamActive = false
        gameState.stateUpdatedAt = Date()
    }

    /// Called once per second by TimerEngine
    func tickOneSecond() {
        if gameState.jamActive && gameState.jamSecondsLeft > 0 {
            gameState.jamSecondsLeft -= 1
        }

        // penalty box basic countdown
        for i in 0..<gameState.slots.count {
            if gameState.slots[i].active && gameState.slots[i].remainingSeconds > 0 {
                gameState.slots[i].remainingSeconds -= 1
            } else if gameState.slots[i].active && gameState.slots[i].remainingSeconds <= 0 {
                gameState.slots[i] = SlotState(id: i)
            }
        }

        gameState.stateUpdatedAt = Date()
    }

    // MARK: - Penalty Box Slot Helpers

    func addToSlot(slotIndex: Int, player: PlayerModel, duration: Int = 30, isJammer: Bool = false) {
        guard slotIndex >= 0 && slotIndex < gameState.slots.count else { return }

        gameState.slots[slotIndex].playerId = player.id
        gameState.slots[slotIndex].playerName = "\(player.name) #\(player.number)"
        gameState.slots[slotIndex].remainingSeconds = duration
        gameState.slots[slotIndex].active = true
        gameState.slots[slotIndex].isJammer = isJammer

        gameState.stateUpdatedAt = Date()
    }

    func releaseSlot(_ index: Int) {
        guard index >= 0 && index < gameState.slots.count else { return }

        gameState.slots[index] = SlotState(id: index)
        gameState.stateUpdatedAt = Date()
    }
    // MARK: - Penalty Tracking
    func recordPenalty(_ penalty: PenaltyModel) {
        // Add to local state
        gameState.penalties.append(penalty)
        gameState.stateUpdatedAt = Date()

        // Save to Parse in background
        Task {
            await savePenaltyToParse(penalty)
        }
    }

    // MARK: - Save Penalty to Parse

    func savePenaltyToParse(_ p: PenaltyModel) async {
        var obj = PenaltyParse()
        obj.objectId = p.id
        obj.playerId = p.playerId
        obj.playerName = p.playerName
        obj.penaltyType = p.penaltyType
        obj.jamNumber = p.jamNumber
        obj.timeServedSeconds = p.timeServedSeconds
        obj.gameId = gameState.gameId

        do {
            _ = try await obj.save()
            print("✅ Saved penalty to Parse: \(p.penaltyType) for \(p.playerName)")
        } catch {
            print("❌ Failed to save penalty: \(error)")
        }
    }
    

}
