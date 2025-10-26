//
//  Untitled.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import SwiftUI

struct ProgressHeaderView: View {
    let completedCount: Int
    let total: Int

    var body: some View {
        let progress = total == 0 ? 0 : Double(completedCount) / Double(total)
        VStack(alignment: .center, spacing: 8) {
            Text(completedCount == 0
                 ? "Your plants are waiting for a sip 💦"
                 : "\(completedCount) of your plants feel loved today ✨")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white.opacity(0.9))
                .transition(.opacity.combined(with: .slide))

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.white.opacity(0.15))
                    .frame(height: 8)
                GeometryReader { geo in
                    let width = geo.size.width
                    Capsule()
                        .fill(Color(red: 0.55, green: 0.95, blue: 0.78))
                        .frame(width: CGFloat(progress) * width, height: 8)
                        .animation(.easeOut(duration: 0.6), value: progress)
                }
                .frame(height: 8)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 8)
    }
}

#Preview {
    ZStack { Color.black.ignoresSafeArea()
        ProgressHeaderView(completedCount: 1, total: 3)
    }.preferredColorScheme(.dark)
}
