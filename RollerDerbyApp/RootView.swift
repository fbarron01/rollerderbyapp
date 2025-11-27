//
//  RootView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var parseAuth: ParseAuthService
    
    var body: some View {
        if parseAuth.isLoggedIn {
            NavigationStack {
                DashboardView()
            }
        } else {
            LoginView()
        }
    }
}

