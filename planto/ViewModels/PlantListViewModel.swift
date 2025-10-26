//
//  Untitled.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import SwiftUI
import Combine   // ⬅️ required for ObservableObject/@Published

@MainActor       // ⬅️ (recommended) keeps UI updates on the main thread
final class PlantListViewModel: ObservableObject {

    // MARK: - Daily rollover (resets completed each new day)
    @AppStorage("lastResetYMD") private var lastResetYMD: String = ""
    
    // MARK: - Screen State
    @Published var plants: [Plant] = []
    @Published var showAddSheet: Bool = false
    @Published var editingIndex: Int? = nil

    // Form state for create/edit
    @Published var plantName: String = ""
    @Published var selectedRoom: String = "Bedroom"
    @Published var selectedLight: String = "Full sun"
    @Published var selectedDays: String = "Every day"
    @Published var selectedWater: String = "20–50 ml"

    // Picker options
    let rooms = ["Bedroom", "Living Room", "Balcony", "Kitchen", "Bathroom"]
    let lights = ["Full sun", "Partial Sun", "Low light"]
    let days = ["Every day", "Every 2 days", "Every 3 days", "Once a week", "Every 10 days", "Every 2 weeks"]
    let waters = ["20–50 ml", "50–100 ml", "100–200 ml", "200–300 ml"]

    var isEditing: Bool { editingIndex != nil }
    /// True when there is at least one plant and all are completed (for today).
      var allCompleted: Bool {
          !plants.isEmpty && plants.allSatisfy { $0.isCompleted }
      }
    /// Call on app launch / foreground / view appear to ensure today's state is fresh.
      func rolloverIfNeeded() {
          let todayKey = Self.ymd(Date())
          guard lastResetYMD != todayKey else { return }

          // New day → reset all completions
          for i in plants.indices {
              plants[i].isCompleted = false
          }
          lastResetYMD = todayKey
      }

      private static func ymd(_ date: Date) -> String {
          let f = DateFormatter()
          f.calendar = Calendar.current
          f.dateFormat = "yyyy-MM-dd"
          return f.string(from: date)
      }
  

    // MARK: - Intents

    func startCreate() {
        editingIndex = nil
        resetForm()
        showAddSheet = true
    }

    func startEdit(for plant: Plant) {
        guard let idx = plants.firstIndex(where: { $0.id == plant.id }) else { return }
        editingIndex = idx
        plantName     = plant.name
        selectedRoom  = plant.room
        selectedLight = plant.light
        selectedDays  = plant.wateringDays
        selectedWater = plant.waterAmount
        showAddSheet  = true
    }

    func toggleCompleted(for plantID: UUID) {
        guard let i = plants.firstIndex(where: { $0.id == plantID }) else { return }
        plants[i].isCompleted.toggle()
    }

    func addNewPlant() {
        let p = Plant(
            name: plantName.isEmpty ? "Unnamed Plant" : plantName,
            room: selectedRoom,
            light: selectedLight,
            wateringDays: selectedDays,
            waterAmount: selectedWater
        )
        plants.append(p)
        resetForm()
    }

    func saveEditedPlant() {
        guard let idx = editingIndex, plants.indices.contains(idx) else { return }
        plants[idx].name          = plantName.isEmpty ? "Unnamed Plant" : plantName
        plants[idx].room          = selectedRoom
        plants[idx].light         = selectedLight
        plants[idx].wateringDays  = selectedDays
        plants[idx].waterAmount   = selectedWater
        editingIndex = nil
        resetForm()
    }

    func deletePlant(at index: Int) {
        guard plants.indices.contains(index) else { return }
        if let editing = editingIndex {
            if editing == index {
                editingIndex = nil
                showAddSheet = false
            } else if index < editing {
                editingIndex = editing - 1
            }
        }
        plants.remove(at: index)
    }

    private func resetForm() {
        plantName = ""
        selectedRoom = "Bedroom"
        selectedLight = "Full sun"
        selectedDays = "Every day"
        selectedWater = "20–50 ml"
    }
}

