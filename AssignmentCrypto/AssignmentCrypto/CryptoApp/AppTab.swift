//
//  AppTab.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// RootTabView.swift
import SwiftUI

enum AppTab: Int, CaseIterable { case analytics, exchange, record, wallet }

struct RootTabView: View {
    @State private var tab: AppTab = .analytics

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch tab {
                case .analytics: PortfolioDashboardScreen()
                case .exchange:  ExchangeScreen()
                case .record:    TransactionsScreen()
                case .wallet:    WalletPlaceholder()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                LinearGradient(colors: [Color.black, Color.black.opacity(0.9)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
            )

            GlassTabBar(selected: $tab)
                .padding(.bottom, 8)
                .padding(.horizontal, 24)
        }
    }
}

struct WalletPlaceholder: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "wallet.pass")
                .font(.system(size: 40, weight: .semibold))
            Text("Wallet")
                .font(.title3).bold()
            Text("Placeholder screen for assets list / profile.")
                .foregroundStyle(.secondary)
        }
    }
}
