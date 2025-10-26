//
//  PlantoApp1App.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//
import SwiftUI
import UserNotifications

@main
struct PlantoApp1App: App {
    @Environment(\.scenePhase) private var scenePhase

    init() {
        // Tell iOS to deliver banners even when app is foreground
        UNUserNotificationCenter.current().delegate = NotificationDelegate.shared
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                // Ask for permission (if needed) and keep the daily reminder scheduled
                NotificationManager.setupDailyReminder()

                // ⚠️ TEMP: schedule a one-off test in 5 seconds
                NotificationManager.scheduleTestNotification(after: 5)
            }
        }
    }
}
