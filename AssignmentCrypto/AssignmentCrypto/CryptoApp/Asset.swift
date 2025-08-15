//
//  Asset.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// Models.swift
import Foundation

struct Asset: Identifiable, Hashable {
    let id = UUID()
    let symbol: String     // "BTC"
    let name: String       // "Bitcoin"
    let iconURL: URL?      // used by AsyncImage
    var priceINR: Double   // current price (mock)
    var deltaPct: Double   // +3.2%
}

enum TxType: String { case sent = "Sent", receive = "Receive", exchange = "Exchange" }

struct Transaction: Identifiable {
    let id = UUID()
    let date: Date
    let type: TxType
    let token: String      // "BTC", "ETH"
    let amount: Double     // positive numeric amount
    let amountINR: Double  // computed/recorded fiat value
}

struct ExchangeQuote {
    let base: String       // e.g., "ETH"
    let quote: String      // e.g., "INR"
    let rate: Double       // 1 base = rate quote
    let spreadPct: Double
    let gasFeeINR: Double
}
