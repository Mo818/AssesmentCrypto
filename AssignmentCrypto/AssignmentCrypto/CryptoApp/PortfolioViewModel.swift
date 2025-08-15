//
//  PortfolioViewModel.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// PortfolioViewModel.swift
import Foundation
import SwiftUI

@MainActor
final class PortfolioViewModel: ObservableObject {
    @Published var portfolioValueINR: Double = 1_573_420.50
    @Published var selectedHorizon: Horizon = .m6
    @Published var assets: [Asset] = []
    @Published var transactions: [Transaction] = []
    @Published var quote = ExchangeQuote(base: "ETH", quote: "INR", rate: 176_138.80, spreadPct: 0.2, gasFeeINR: 422.73)

    // chart points (mock, animatable)
    @Published var chartPoints: [Double] = (0..<24).map { _ in Double.random(in: 0.6...1.2) }

    enum Horizon: String, CaseIterable, Identifiable {
        case h1 = "1h", h8 = "8h", d1 = "1d", w1 = "1w", m1 = "1m", m6 = "6m"
        var id: String { rawValue }
    }

    init() {
        assets = [
            Asset(symbol: "BTC", name: "Bitcoin",
                  iconURL: URL(string: "https://cryptologos.cc/logos/bitcoin-btc-logo.png"),
                  priceINR: 75_62_502.14, deltaPct: 3.2),
            Asset(symbol: "ETH", name: "Ether",
                  iconURL: URL(string: "https://cryptologos.cc/logos/ethereum-eth-logo.png"),
                  priceINR: 17_91_025.90, deltaPct: -1.2),
            Asset(symbol: "LTC", name: "Litecoin",
                  iconURL: URL(string: "https://cryptologos.cc/logos/litecoin-ltc-logo.png"),
                  priceINR: 5_42_100.12, deltaPct: 0.9)
        ]

        let now = Date()
        transactions = [
            Transaction(date: Calendar.current.date(byAdding: .day, value: -1, to: now)!, type: .receive, token: "BTC", amount: 0.002126, amountINR: 10_254),
            Transaction(date: Calendar.current.date(byAdding: .day, value: -2, to: now)!, type: .sent, token: "ETH", amount: 0.003126, amountINR: 6_842),
            Transaction(date: Calendar.current.date(byAdding: .day, value: -3, to: now)!, type: .sent, token: "LTC", amount: 0.02126, amountINR: 2_130)
        ]
    }

    func randomizeChart() {
        withAnimation(.easeInOut(duration: 0.8)) {
            chartPoints = (0..<24).map { _ in Double.random(in: 0.6...1.2) }
        }
    }

    func convert(baseAmount: Double) -> Double {
        // baseAmount * rate * (1 - spread) - gas fee (only when converting to quote/fiat)
        let gross = baseAmount * quote.rate
        let net = gross * (1.0 - quote.spreadPct / 100.0) - quote.gasFeeINR
        return max(net, 0)
    }
}
