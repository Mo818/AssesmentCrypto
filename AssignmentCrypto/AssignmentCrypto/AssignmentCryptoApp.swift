//
//  AssignmentCryptoApp.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//

import SwiftUI

@main
struct AssignmentCryptoApp: App {
    @StateObject private var portfolio = PortfolioViewModel()
    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(portfolio)
                .preferredColorScheme(.dark) // prioritize dark mode
        }
    }
}

//AssignmentCryptoApp
