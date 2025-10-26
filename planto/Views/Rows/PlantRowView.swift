//
//  PlantRowView.swift
//  PlantoApp
//

import SwiftUI

struct PlantRowView: View {
    let plant: Plant
    let showDivider: Bool                    // <— new flag to draw divider under the row
    var onToggleCompleted: () -> Void
    var onTapEdit: () -> Void
    var onDelete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .center, spacing: 12) {

                // ✅ Check button
                Button(action: onToggleCompleted) {
                    Image(systemName: plant.isCompleted ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 22))
                        .foregroundColor(
                            plant.isCompleted
                            ? Color(red: 0.41, green: 0.88, blue: 0.72)
                            : .gray.opacity(0.8)
                        )
                }
                .buttonStyle(.plain)

                // 🌱 Info column (tap opens editor)
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 4) {
                        Image(systemName: "paperplane")
                            .font(.system(size: 12))
                            .foregroundColor(.gray.opacity(0.8))
                        Text("in \(plant.room)")
                            .font(.system(size: 13))
                            .foregroundColor(.gray.opacity(0.8))
                    }

                    Text(plant.name)
                        .font(.system(size: 28))
                        .foregroundColor(plant.isCompleted ? Color.gray.opacity(0.7) : .white)
                        .padding(.top, 2)
                        .animation(.easeInOut(duration: 0.3), value: plant.isCompleted)

                    // ☀️💧 Tags
                    HStack(spacing: 8) {
                        HStack(spacing: 4) {
                            Image(systemName: lightSymbol(for: plant.light))
                                .font(.system(size: 12))
                                .foregroundColor(Color(red: 0.95, green: 0.82, blue: 0.32))
                            Text(plant.light)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(Color(red: 0.90, green: 0.84, blue: 0.60))
                        }
                        .padding(.vertical, 6)
                        .padding(.horizontal, 9)
                        .background(Color(red: 0.13, green: 0.13, blue: 0.14))
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                        HStack(spacing: 4) {
                            Image(systemName: "drop")
                                .font(.system(size: 12))
                                .foregroundColor(Color(red: 0.68, green: 0.88, blue: 0.97))
                            Text(plant.waterAmount)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(Color(red: 0.68, green: 0.88, blue: 0.97))
                        }
                        .padding(.vertical, 5)
                        .padding(.horizontal, 9)
                        .background(Color(red: 0.13, green: 0.13, blue: 0.14))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    // Grayer when completed (about 40–50%)
                    .saturation(plant.isCompleted ? 0.4 : 1.0)
                    .opacity(plant.isCompleted ? 0.5 : 1.0)
                    .animation(.easeInOut(duration: 0.25), value: plant.isCompleted)
                }
                .contentShape(Rectangle())
                .onTapGesture(perform: onTapEdit)

                Spacer()
            }

            // 🔹 Divider between reminders (hidden for last row)
            if showDivider {
                Divider()
                    .background(Color.white.opacity(0.15))
                    .padding(.leading)  // aligns the line under the text/tags, not under the circle
                    .padding(.top, 8)
            }
        }
        // Swipe-to-delete
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive, action: onDelete) {
                Label("Delete", systemImage: "trash")
            }
        }
        .listRowInsets(EdgeInsets(top: 10, leading: 24, bottom: 10, trailing: 24))
        .listRowBackground(Color.clear)
        .listRowSeparator(.hidden)
    }
}

#Preview {
    ZStack { Color.black.ignoresSafeArea()
        List {
            PlantRowView(
                plant: Plant.sample,
                showDivider: true,
                onToggleCompleted: {},
                onTapEdit: {},
                onDelete: {}
            )
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
    .preferredColorScheme(.dark)
}
