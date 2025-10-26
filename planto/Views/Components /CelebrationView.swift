//
//  CelebrationView.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import SwiftUI

struct CelebrationView: View {
    var body: some View {
        VStack {
            Spacer()
            Image("Celebration") // Make sure your image in Assets is named exactly "Celebration"
                .resizable()
                .scaledToFit()
                .frame(width: 260, height: 260)
                .shadow(color: Color.black.opacity(0.4), radius: 14, y: 8)
                .padding(.bottom, 60)
            Spacer()
        }
        .padding(.horizontal, 24)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        CelebrationView()
    }
    .preferredColorScheme(.dark)
}
