//
//  Glass.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//


import SwiftUI

/// A glossy, "liquid glass" press effect that keeps your existing tint color.
/// Uses your `glassEffect` modifier for the base frosted look.
struct LiquidGlassButtonStyle: ButtonStyle {
    var tint: Color
    var height: CGFloat = 44
    var cornerRadius: CGFloat = 22

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .semibold))
            .foregroundColor(.white)
            .frame(maxWidth: 280, minHeight: height)
        
            // base color (so your brand/tint stays the same)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(tint)
            )
            // your existing frosted look
            .glassEffect(cornerRadius: 280)

            // glossy sweep that shifts a little when pressed
            .overlay(GlossySweep(isPressed: configuration.isPressed,
                                 cornerRadius: 280))


            // soft wobble & slight “depress” on press
            .scaleEffect(configuration.isPressed ? 0.90 : 1.0)
            .animation(.spring(response: 0.80, dampingFraction: 0.2),
                       value: configuration.isPressed)
    }
}
extension View {
    func glassEffect(cornerRadius: CGFloat, tint: Color = .clear) -> some View {
        self.background(
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(.ultraThinMaterial)
                .overlay(
                    tint.opacity(0.03)
                        .blendMode(.plusLighter)
                )
        )
    }
}


// MARK: - Subviews

/// A subtle glossy highlight that moves when pressed (no timer needed).
private struct GlossySweep: View {
    var isPressed: Bool
    var cornerRadius: CGFloat

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let offsetX: CGFloat = isPressed ? width * 0.01: -width * 0.01
            let offsetY: CGFloat = isPressed ? -1 : 1

            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            .white.opacity(0.40),
                            .white.opacity(0.10),
                            .clear
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .blendMode(.plusLighter)
                .offset(x: offsetX, y: offsetY)
                .animation(.easeInOut(duration: 0.35), value: isPressed)
        }
        .allowsHitTesting(false)
    }
}

/// Expanding ring that fades quickly—gives that "liquid ripple" click.
private struct RippleRing: View {
    var active: Bool
    var cornerRadius: CGFloat
    var tint: Color

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .stroke(
                LinearGradient(
                    colors: [tint.opacity(0.7), tint.opacity(0.2)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                lineWidth: 1
            )
            .scaleEffect(active ? 1.06 : 0.92)
            .opacity(active ? 0.55 : 0.0)
            .animation(.spring(response: 0.35, dampingFraction: 0.6),
                       value: active)
            .allowsHitTesting(false)
    }
}
