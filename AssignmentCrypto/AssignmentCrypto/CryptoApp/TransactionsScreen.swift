//
//  TransactionsScreen.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// TransactionsScreen.swift
import SwiftUI

struct TransactionsScreen: View {
    @EnvironmentObject var vm: PortfolioViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {

                // large portfolio card
                RoundedRectangle(cornerRadius: 18)
                    .fill(LinearGradient(colors: [Color.purple.opacity(0.9), Color.blue.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .overlay(
                        VStack(alignment: .leading, spacing: 6) {
                            Text("INR").font(.caption).opacity(0.85)
                            Text(vm.portfolioValueINR, format: .currency(code: "INR"))
                                .font(.system(size: 34, weight: .heavy))
                            Text("+ ₹1,342  •  +4.6%").font(.caption).opacity(0.9)
                        }
                        .padding(16)
                    )
                    .frame(height: 120)

                // action group
                HStack(spacing: 14) {
                    CircleAction(icon: "arrow.up.right", title: "Send")
                    CircleAction(icon: "plus", title: "")
                    CircleAction(icon: "arrow.down.left", title: "Receive")
                }.frame(maxWidth: .infinity)

                // list of transactions
                Text("Transactions").font(.headline)
                VStack(spacing: 10) {
                    ForEach(vm.transactions) { tx in
                        TransactionRow(tx: tx)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 20)
        }
    }

    private func CircleAction(icon: String, title: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.headline)
                .frame(width: 44, height: 44)
                .background(Circle().fill(Color.white.opacity(0.06)))
            if !title.isEmpty {
                Text(title).font(.caption).opacity(0.8)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct TransactionRow: View {
    let tx: Transaction
    var body: some View {
        HStack {
            let icon: String = {
                switch tx.type {
                case .sent: return "arrow.up.right"
                case .receive: return "arrow.down.left"
                case .exchange: return "arrow.left.arrow.right"
                }
            }()

            Image(systemName: icon)
                .frame(width: 34, height: 34)
                .background(Circle().fill(Color.white.opacity(0.06)))
            VStack(alignment: .leading, spacing: 2) {
                Text(tx.type.rawValue).font(.subheadline).bold()
                Text(tx.date, style: .date).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            VStack(alignment: .trailing) {
                Text("\(tx.token) \(tx.amount, specifier: "%.6f")").font(.caption)
                Text(tx.amountINR, format: .currency(code: "INR")).font(.footnote).opacity(0.85)
            }
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 12).fill(Color.white.opacity(0.04)))
    }
}
