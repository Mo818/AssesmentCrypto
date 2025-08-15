//
//  ExchangeScreen.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// ExchangeScreen.swift
import SwiftUI

struct ExchangeScreen: View {
    @EnvironmentObject var vm: PortfolioViewModel
    @State private var baseAmount: String = "2.640"
    @State private var isSwapped = false
    @State private var showToast = false

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Button(action: {}) { Image(systemName: "chevron.left") }
                Spacer()
                Text("Exchange").font(.headline)
                Spacer()
                Image(systemName: "bell")
            }
            .padding(.horizontal, 8)

            VStack(spacing: 14) {
                SwapCard(title: isSwapped ? "INR" : "ETH",
                         subtitle: isSwapped ? "Send" : "Send",
                         balanceTitle: "Balance", balance: "10,254",
                         content: {
                    HStack {
                        TextField("0.0000", text: $baseAmount)
                            .keyboardType(.decimalPad)
                            .font(.title3).bold()
                            .foregroundStyle(.white)
                        Spacer()
                    }
                })

                // swap grabber
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        isSwapped.toggle()
                    }
                } label: {
                    Image(systemName: "arrow.up.arrow.down.circle.fill")
                        .font(.system(size: 28, weight: .bold))
                        .symbolRenderingMode(.hierarchical)
                }

                let quoteTitle = isSwapped ? "ETH" : "INR"
                SwapCard(title: quoteTitle,
                         subtitle: "Receive",
                         balanceTitle: "Balance", balance: "4,35,804") {
                    let amount = Double(baseAmount) ?? 0
                    let value = vm.convert(baseAmount: isSwapped ? amount / vm.quote.rate : amount)
                    Text(value, format: .currency(code: "INR"))
                        .font(.title3).bold()
                }
            }

            Button {
                showToast = true
            } label: {
                Text("Exchange")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(RoundedRectangle(cornerRadius: 14).fill(Color.blue))
            }
            .buttonStyle(.plain)
            .padding(.top, 8)
            .alert("Thank You", isPresented: $showToast) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Your exchange order has been placed.")
            }

            // summary
            VStack(spacing: 10) {
                SummaryRow(title: "Rate", value: "1 ETH = \(vm.quote.rate.formatted(.currency(code: "INR")))")
                SummaryRow(title: "Spread", value: String(format: "%.1f%%", vm.quote.spreadPct))
                SummaryRow(title: "Gas fee", value: vm.quote.gasFeeINR.formatted(.currency(code: "INR")))
                SummaryRow(title: "You will receive", value: (vm.convert(baseAmount: Double(baseAmount) ?? 0)).formatted(.currency(code: "INR")), emphasis: true)
            }
            .padding(16)
            .background(RoundedRectangle(cornerRadius: 14).fill(Color.white.opacity(0.04)))

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }

    private func SummaryRow(title: String, value: String, emphasis: Bool = false) -> some View {
        HStack {
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text(value).font(emphasis ? .title3.weight(.bold) : .body.weight(.semibold))
        }
    }
}

struct SwapCard<Content: View>: View {
    let title: String
    let subtitle: String
    let balanceTitle: String
    let balance: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                HStack(spacing: 8) {
                    Circle().fill(Color.white.opacity(0.12)).frame(width: 28, height: 28)
                    Text(title).bold()
                    Image(systemName: "chevron.down").font(.caption)
                }
                Spacer()
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }

            content

            HStack {
                Text(balanceTitle).font(.caption2).foregroundStyle(.secondary)
                Spacer()
                Text(balance).font(.caption2).foregroundStyle(.secondary)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(Color.white.opacity(0.06)))
        )
    }
}
