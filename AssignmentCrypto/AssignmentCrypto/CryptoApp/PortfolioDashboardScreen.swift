//
//  PortfolioDashboardScreen.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// PortfolioDashboardScreen.swift
import SwiftUI

struct PortfolioDashboardScreen: View {
    @EnvironmentObject var vm: PortfolioViewModel
    @State private var showMenu = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {

                // Top header card
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(LinearGradient(colors: [Color.blue.opacity(0.9), Color.purple.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 140)

                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Button { showMenu.toggle() } label: {
                                Image(systemName: "line.3.horizontal")
                            }
                            Spacer()
                            Image(systemName: "bell").opacity(0.9)
                        }
                        .font(.headline)

                        Text("Portfolio Value ▸")
                            .font(.footnote).opacity(0.85)

                        Text(vm.portfolioValueINR, format: .currency(code: "INR"))
                            .font(.system(size: 34, weight: .heavy, design: .rounded))
                    }
                    .padding(16)
                }

                // horizon chips
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(PortfolioViewModel.Horizon.allCases) { h in
                            Button {
                                vm.selectedHorizon = h
                                vm.randomizeChart()
                            } label: {
                                Text(h.rawValue)
                                    .font(.caption).bold()
                                    .padding(.vertical, 6).padding(.horizontal, 12)
                                    .background(
                                        Capsule().fill(h == vm.selectedHorizon ? Color.white.opacity(0.12) : Color.white.opacity(0.05))
                                    )
                            }.buttonStyle(.plain)
                        }
                    }.padding(.horizontal, 4)
                }

                // chart
                PortfolioChart(points: vm.chartPoints)
                    .frame(height: 180)
                    .padding(.top, 8)

                // asset cards row
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 14) {
                        ForEach(vm.assets) { asset in
                            AssetCard(asset: asset)
                        }
                    }
                }

                // Recent transactions
                VStack(alignment: .leading, spacing: 10) {
                    Text("Recent Transactions")
                        .font(.headline)
                    VStack(spacing: 10) {
                        ForEach(vm.transactions) { tx in
                            TransactionRow(tx: tx)
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 88)
        }
    }
}
