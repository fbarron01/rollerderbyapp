//
//  PlayerListView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// PlayerListView.swift
// (SwiftUI file)

//
//  PlayerListView.swift
//

import SwiftUI

struct PlayerListView: View {
    @EnvironmentObject var gameSync: GameSyncService

    @State private var name = ""
    @State private var number = ""
    @State private var color = "white"
    @State private var loading = false

    var body: some View {
        VStack {
            Form {
                TextField("Name", text: $name)
                TextField("Number", text: $number)
                    .keyboardType(.numberPad)

                Picker("Color", selection: $color) {
                    Text("White").tag("white")
                    Text("Black").tag("black")
                }
                .pickerStyle(.segmented)

                Button("Add Player") {
                    Task {
                        loading = true

                        let newP = PlayerModel(
                            name: name.isEmpty ? "Unknown" : name,
                            number: number.isEmpty ? "0" : number,
                            teamColor: color
                        )

                        gameSync.addPlayer(newP)

                        // small delay allows Parse to finish before reloading
                        try? await Task.sleep(nanoseconds: 200_000_000) // 0.2 sec

                        await gameSync.loadPlayersFromParse()

                        name = ""
                        number = ""
                        color = "white"
                        loading = false
                    }
                }

                .disabled(name.isEmpty || number.isEmpty)
            }

            List {
                ForEach(gameSync.gameState.players) { p in
                    HStack {
                        Text("\(p.name) #\(p.number)")
                        Spacer()
                        Text(p.teamColor.capitalized)

                        Button("Delete") {
                            Task {
                                loading = true
                                gameSync.removePlayer(id: p.id)
                                await gameSync.loadPlayersFromParse()
                                loading = false
                            }
                        }
                        .foregroundColor(.red)
                    }
                }
            }
        }
        .overlay {
            if loading {
                ProgressView().scaleEffect(1.4)
            }
        }
        .task {
            await gameSync.loadPlayersFromParse()
        }
        .navigationTitle("Players")
    }
}
