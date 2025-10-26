//
//  PlantSheetView.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import SwiftUI

enum PlantSheetMode { case create, edit }

struct PlantSheetView: View {
    let mode: PlantSheetMode
    @Binding var showSheet: Bool

    var onSave: () -> Void
    var onDelete: (() -> Void)? // edit mode only

    @Binding var plantName: String
    @Binding var selectedRoom: String
    @Binding var selectedLight: String
    @Binding var selectedDays: String
    @Binding var selectedWater: String

    let rooms: [String]
    let lights: [String]
    let days: [String]
    let waters: [String]

    var body: some View {
        ZStack {
            Color.black.opacity(0.4).ignoresSafeArea()
            VStack {
                Spacer()
                VStack(spacing: 38) {
                    // Header
                    HStack {
                        Button(action: { showSheet = false }) {
                            Image(systemName: "xmark")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 44, height: 44)
                                .background(Circle().fill(Color.black.opacity(0.25)))
                                .overlay(Circle().stroke(Color.white.opacity(0.15), lineWidth: 1))
                        }
                        Spacer()
                        Text(mode == .edit ? "Edit Reminder" : "Set Reminder")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                        Spacer()
                        Button(action: {
                            onSave()
                            showSheet = false
                        }) {
                            Image(systemName: "checkmark")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 44, height: 44)
                                .background(Circle().fill(Color("CornerButton")))
                                .overlay(Circle().stroke(Color.white.opacity(0.2), lineWidth: 1))
                                .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 3)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)

                    // Form
                    VStack(spacing: 30) {
                        fieldRow(label: "Plant Name", text: $plantName)
                        pickerGroup(label1: "Room", icon1: "paperplane", selection1: $selectedRoom, options1: rooms,
                                    label2: "Light", icon2: "sun.max", selection2: $selectedLight, options2: lights)
                        pickerGroup(label1: "Watering Days", icon1: "calendar", selection1: $selectedDays, options1: days,
                                    label2: "Water", icon2: "drop", selection2: $selectedWater, options2: waters)
                    }
                    .padding(.horizontal, 30)

                    // Delete (edit)
                    if mode == .edit, let onDelete {
                        Button(role: .destructive, action: onDelete) {
                            Text("Delete Reminder")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(Color(red: 0.93, green: 0.34, blue: 0.30))
                                .frame(maxWidth: .infinity, minHeight: 56)
                                .background(Color(red: 0.16, green: 0.16, blue: 0.17))
                                .clipShape(RoundedRectangle(cornerRadius: 28))
                                .overlay(RoundedRectangle(cornerRadius: 28).stroke(Color.white.opacity(0.05), lineWidth: 1))
                                .padding(.horizontal, 24)
                        }
                        .padding(.top, 4)
                    }

                    Spacer()
                }
                .background(
                    Color(red: 0.12, green: 0.12, blue: 0.13)
                        .clipShape(RoundedCornerShape(radius: 36, corners: [.topLeft, .topRight]))
                        .shadow(color: .black.opacity(0.6), radius: 12, x: 0, y: -6)
                )
                .ignoresSafeArea(edges: .bottom)
                .transition(.move(edge: .bottom))
            }
        }
    }

    // MARK: - Field builders
    func fieldRow(label: String, text: Binding<String>) -> some View {
        HStack {
            Text(label).foregroundColor(.white)
            TextField("Pothos", text: text)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(red: 0.16, green: 0.16, blue: 0.17))
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .overlay(RoundedRectangle(cornerRadius: 28).stroke(Color.white.opacity(0.05), lineWidth: 1))
        .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
    }

    func pickerGroup(label1: String, icon1: String, selection1: Binding<String>, options1: [String],
                     label2: String, icon2: String, selection2: Binding<String>, options2: [String]) -> some View {
        VStack(spacing: -10) {
            pickerRow(label: label1, icon: icon1, selection: selection1, options: options1)
            Divider().background(Color.white.opacity(0.15)).padding(.leading, 44)
            pickerRow(label: label2, icon: icon2, selection: selection2, options: options2)
        }
        .padding(.vertical, -8)
        .background(Color(red: 0.16, green: 0.16, blue: 0.17))
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .overlay(RoundedRectangle(cornerRadius: 28).stroke(Color.white.opacity(0.05), lineWidth: 1))
        .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
    }

    func pickerRow(label: String, icon: String, selection: Binding<String>, options: [String]) -> some View {
        HStack {
            Label(label, systemImage: icon).foregroundColor(.white)
            Spacer()
            Picker("", selection: selection) {
                ForEach(options, id: \.self) { Text($0).tag($0) }
            }
            .pickerStyle(MenuPickerStyle())
            .tint(.gray)
        }
        .padding()
    }
}

#Preview {
    PlantSheetView(
        mode: .create,
        showSheet: .constant(true),
        onSave: {},
        onDelete: nil,
        plantName: .constant(""),
        selectedRoom: .constant("Bedroom"),
        selectedLight: .constant("Full sun"),
        selectedDays: .constant("Every day"),
        selectedWater: .constant("20–50 ml"),
        rooms: ["Bedroom","Kitchen"],
        lights: ["Full sun","Low light"],
        days: ["Every day","Once a week"],
        waters: ["20–50 ml"]
    )
    .preferredColorScheme(.dark)
}
