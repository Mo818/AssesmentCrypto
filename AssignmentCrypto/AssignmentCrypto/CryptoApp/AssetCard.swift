//
//  AssetCard.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// AssetCard.swift
import SwiftUI

struct AssetCard: View {
    let asset: Asset

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: asset.iconURL) { phase in
                switch phase {
                case .success(let img):
                    img.resizable().scaledToFit()
                case .failure(_):
                    Image(systemName: "bitcoinsign.circle.fill").resizable().scaledToFit()
                default:
                    ProgressView()
                }
            }
            .frame(width: 36, height: 36)
            .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text("\(asset.name) (\(asset.symbol))")
                    .font(.subheadline).bold()
                Text(asset.priceINR, format: .currency(code: "INR"))
                    .font(.footnote).foregroundStyle(.secondary)
            }

            Spacer()

            Text(String(format: "%@%.1f%%", asset.deltaPct >= 0 ? "+" : "", asset.deltaPct))
                .font(.footnote).bold()
                .foregroundStyle(asset.deltaPct >= 0 ? Color.green : Color.red)
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color.white.opacity(0.05)))
    }
}
