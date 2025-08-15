//
//  PortfolioChart.swift
//  AssignmentCrypto
//
//  Created by Mohseen Shaikh on 15/08/2025.
//


// PortfolioChart.swift
import SwiftUI

struct PortfolioChart: View {
    let points: [Double]

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let maxY = (points.max() ?? 1)
            let minY = (points.min() ?? 0)
            let span = max(maxY - minY, 0.0001)

            let path = Path { p in
                for (i, y) in points.enumerated() {
                    let xPos = CGFloat(i) / CGFloat(points.count - 1) * w
                    let yPos = h - CGFloat((y - minY) / span) * h
                    if i == 0 { p.move(to: CGPoint(x: xPos, y: yPos)) }
                    else { p.addLine(to: CGPoint(x: xPos, y: yPos)) }
                }
            }

            ZStack(alignment: .bottom) {
                path
                    .stroke(Color.white.opacity(0.9), lineWidth: 2)
                    .shadow(color: Color.blue.opacity(0.3), radius: 8, y: 6)
                path
                    .fill(
                        LinearGradient(colors: [Color.white.opacity(0.22), Color.clear], startPoint: .top, endPoint: .bottom)
                    )
                    .opacity(0.25)
            }
        }
        .background(RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.04)))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .onAppear { /* could animate in */ }
    }
}
