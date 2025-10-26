//
//  StartPlantView.swift
//  PlantoApp
//

import SwiftUI



struct StartPlantView: View {
    @StateObject private var vm = PlantListViewModel()
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 14) {
                // MARK: Header
                VStack(spacing: 14) {
                    HStack {
                        Text("My Plants 🌱")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        Spacer()
                    }
                    Divider().background(Color.white.opacity(1))
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)

                // MARK: Progress Section (hide on celebration)
                if !vm.plants.isEmpty && !vm.allCompleted {
                    ProgressHeaderView(
                        completedCount: vm.plants.filter { $0.isCompleted }.count,
                        total: vm.plants.count
                    )
                }

                // MARK: Main Content
                Group {
                    if vm.allCompleted {
                        // 🎉 Celebration view
                        CelebrationView()
                    } else if !vm.plants.isEmpty {
                        List {
                            ForEach(Array(vm.plants.enumerated()), id: \.element.id) { idx, plant in
                                PlantRowView(
                                    plant: plant,
                                    showDivider: idx < vm.plants.count - 1,
                                    onToggleCompleted: { vm.toggleCompleted(for: plant.id) },
                                    onTapEdit: { vm.startEdit(for: plant) },
                                    onDelete: {
                                        if let i = vm.plants.firstIndex(where: { $0.id == plant.id }) {
                                            withAnimation { vm.deletePlant(at: i) }
                                        }
                                    }
                                )
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                        .background(Color.black)
                        .id(vm.plants.count)
                        .allowsHitTesting(!vm.plants.isEmpty)
                    } else {
                        // Empty state (first-time user)
                        Spacer()

                        Image("AppPlanto")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 164, height: 200)
                            .shadow(color: Color.green.opacity(0.2), radius: 10, y: 5)
                            .padding(.bottom, 10)

                        Text("Start your plant journey!")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.white)

                        Text("Now all your plants will be in one place and we will help you take care of them :)🪴")
                            .font(.system(size: 16))
                            .foregroundColor(.white.opacity(0.6))
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: 300)
                            .padding(.horizontal, 20)
                            .padding(.top, 20)

                        Spacer()

                        Button(action: { vm.startCreate() }) {
                            Text("Set Plant Reminder")
                        }
                        .buttonStyle(
                            LiquidGlassButtonStyle(
                                tint: Color("CornerButton"),
                                height: 44,
                                cornerRadius: 1000    // pill shape like you had
                            )
                        )
                        .shadow(radius: 34)
                        .contentShape(Rectangle())
                        .zIndex(2)
                        .padding(.bottom, 60)

                    }
                }

                Spacer(minLength: 0)
            }

            // MARK: Floating + button
            if (!vm.plants.isEmpty && !vm.allCompleted) || vm.allCompleted {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            vm.startCreate()
                        }   label: {
                            
                            Image(systemName: "plus")
                                .font(.system(size: 26, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(Color("CornerButton"))
                                .clipShape(Circle())
                                .shadow(color: Color.green.opacity(0.4), radius: 8, x: 0, y: 4)
                                .glassEffect()
                        }
                        .padding(.trailing, 28)
                        .padding(.bottom, 28)
                    }
                }
                .transition(.opacity)
            }
        }

        // MARK: Full-screen sheet
        .fullScreenCover(isPresented: $vm.showAddSheet) {
            PlantSheetView(
                mode: vm.isEditing ? .edit : .create,
                showSheet: $vm.showAddSheet,
                onSave: {
                    if vm.isEditing { vm.saveEditedPlant() }
                    else { vm.addNewPlant() }
                },
                onDelete: vm.isEditing ? {
                    if let idx = vm.editingIndex, vm.plants.indices.contains(idx) {
                        vm.deletePlant(at: idx)
                    }
                } : nil,
                plantName: $vm.plantName,
                selectedRoom: $vm.selectedRoom,
                selectedLight: $vm.selectedLight,
                selectedDays: $vm.selectedDays,
                selectedWater: $vm.selectedWater,
                rooms: vm.rooms, lights: vm.lights, days: vm.days, waters: vm.waters
            )
        }
        // Ensure daily reset runs
        .onAppear { vm.rolloverIfNeeded() }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active { vm.rolloverIfNeeded() }
        }
    }
}

#Preview {
    StartPlantView().preferredColorScheme(.dark)
}
