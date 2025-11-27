//
//  ParseAuthService.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

import Foundation
import ParseSwift
import Combine

struct AppUser: ParseUser {
    var emailVerified: Bool?
    
    var authData: [String : [String : String]?]?
    
    var originalData: Data?
    

    // Required ParseObject fields
    var objectId: String?
    var createdAt: Date?
    var updatedAt: Date?
    var ACL: ParseACL?

    // Required ParseUser fields
    var username: String?
    var password: String?
    var email: String?

    // init() required
    init() {}
}

final class ParseAuthService: ObservableObject {
    static let shared = ParseAuthService()

    @Published var currentUser: AppUser?
    @Published var isLoggedIn: Bool = false

    private init() {
        currentUser = try? AppUser.current
        isLoggedIn = (currentUser != nil)
    }

    func signup(username: String, password: String, email: String?) async throws {
        var newUser = AppUser()
        newUser.username = username
        newUser.password = password
        newUser.email = email

        let signedUp = try await newUser.signup()

        DispatchQueue.main.async {
            self.currentUser = signedUp
            self.isLoggedIn = true
        }
    }

    func login(username: String, password: String) async throws {
        let loggedIn = try await AppUser.login(username: username, password: password)
        DispatchQueue.main.async {
            self.currentUser = loggedIn
            self.isLoggedIn = true
        }
    }

    func logout() async throws {
        try await AppUser.logout()
        DispatchQueue.main.async {
            self.currentUser = nil
            self.isLoggedIn = false
        }
    }

    func continueAsGuest() {
        currentUser = nil
        isLoggedIn = false
    }
}
