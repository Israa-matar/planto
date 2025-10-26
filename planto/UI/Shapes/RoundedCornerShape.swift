//
//  RoundedCornerShape.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import SwiftUI

struct RoundedCornerShape: Shape {
    var radius: CGFloat = 0.0
    var corners: UIRectCorner = .allCorners
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
