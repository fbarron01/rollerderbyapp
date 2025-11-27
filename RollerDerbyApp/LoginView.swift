//
//  LoginView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// LoginView.swift
// (SwiftUI file)

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var auth: ParseAuthService
    @EnvironmentObject var ably: AblyService
    @EnvironmentObject var gameSync: GameSyncService
    @EnvironmentObject var timerEngine: TimerEngine

    @State private var username = ""
    @State private var password = ""
    @State private var email = ""
    @State private var isLoading = false
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "figure.walk")
                .resizable()
                .frame(width: 80, height: 80)
                .padding(.top, 40)

            TextField("Username", text: $username).textFieldStyle(.roundedBorder)
            SecureField("Password", text: $password).textFieldStyle(.roundedBorder)
            TextField("Email (signup)", text: $email).textFieldStyle(.roundedBorder)

            if let err = errorMessage {
                Text(err).foregroundColor(.red).font(.caption)
            }

            HStack {
                Button("Login") {
                    Task {
                        do {
                            isLoading = true
                            try await auth.login(username: username, password: password)
                        } catch {
                            errorMessage = "Login failed: \(error.localizedDescription)"
                        }
                        isLoading = false
                    }
                }
                .buttonStyle(.borderedProminent)

                Button("Sign Up") {
                    Task {
                        do {
                            isLoading = true
                            try await auth.signup(username: username, password: password, email: email.isEmpty ? nil : email)
                        } catch {
                            errorMessage = "Signup failed: \(error.localizedDescription)"
                        }
                        isLoading = false
                    }
                }
                .buttonStyle(.bordered)
            }

            Button("Continue as Guest") {
                auth.continueAsGuest()
            }
            .padding(.top, 8)

            Spacer()
        }
        .padding()
        .navigationTitle("Roller Derby — Login")
    }
}
