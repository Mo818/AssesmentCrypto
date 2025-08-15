//
//  GlassTabBar.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// GlassTabBar.swift
import SwiftUI

struct GlassTabBar: View {
    @Binding var selected: AppTab

    var body: some View {
        HStack(spacing: 22) {
            TabItem(icon: "chart.line.uptrend.xyaxis", label: "Analytics", isOn: selected == .analytics) { selected = .analytics }
            TabItem(icon: "arrow.left.arrow.right",     label: "Exchange",  isOn: selected == .exchange)  { selected = .exchange }
            TabItem(icon: "doc.text.magnifyingglass",   label: "Record",    isOn: selected == .record)    { selected = .record }
            TabItem(icon: "wallet.pass",                label: "Wallet",    isOn: selected == .wallet)    { selected = .wallet }

            Button {} label: {
                Image(systemName: "plus")
                    .font(.system(size: 18, weight: .bold))
                    .frame(width: 42, height: 42)
                    .background(.ultraThinMaterial, in: Circle())
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 26).strokeBorder(Color.white.opacity(0.08))
                )
                .shadow(color: .black.opacity(0.35), radius: 20, y: 8)
        )
        .frame(height: 68)
    }

    private func TabItem(icon: String, label: String, isOn: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: icon).font(.system(size: 16, weight: .semibold))
                Text(label).font(.caption).bold().opacity(isOn ? 1 : 0.0)
            }
            .padding(.vertical, 10).padding(.horizontal, 14)
            .background(
                Capsule(style: .continuous)
                    .fill(isOn ? Color.blue : Color.clear)
                    .opacity(isOn ? 0.25 : 0)
            )
            .foregroundStyle(isOn ? .white : .secondary)
        }
        .buttonStyle(.plain)
    }
}
