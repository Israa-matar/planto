//
//  Plant.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import Foundation

struct Plant: Identifiable, Equatable, Codable {
    let id: UUID
    var name: String
    var room: String
    var light: String
    var wateringDays: String
    var waterAmount: String
    var isCompleted: Bool

    init(
        id: UUID = UUID(),
        name: String,
        room: String,
        light: String,
        wateringDays: String,
        waterAmount: String,
        isCompleted: Bool = false
    ) {
        self.id = id
        self.name = name
        self.room = room
        self.light = light
        self.wateringDays = wateringDays
        self.waterAmount = waterAmount
        self.isCompleted = isCompleted
    }

    static let sample = Plant(
        name: "Pothos",
        room: "Bedroom",
        light: "Full sun",
        wateringDays: "Every day",
        waterAmount: "20–50 ml"
    )
}
