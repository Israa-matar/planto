//
//  NotificationManager.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import Foundation
import UserNotifications
import UIKit

/// Central place to request permission and schedule/cancel local notifications.
enum NotificationManager {
    // Fire a single test notification after N seconds (no repeat).
    static func scheduleTestNotification(after seconds: Int = 5) {
        // Make sure we have permission
        requestAuthorizationIfNeeded { granted in
            guard granted else {
                print("⚠️ Notifications not granted; cannot schedule test.")
                return
            }

            let content = UNMutableNotificationContent()
            content.title = "🔔 Test: Planto reminder"
            content.body  = "If you can see this, local notifications are working! 🌱"
            content.sound = .default
            content.badge = 1

            // One-off trigger in N seconds
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: TimeInterval(seconds), repeats: false)

            // Use a simple id for this single test
            let id = "test-notification-once"
            UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id])

            let request = UNNotificationRequest(identifier: id, content: content, trigger: trigger)
            UNUserNotificationCenter.current().add(request) { error in
                if let error = error {
                    print("⚠️ Failed to schedule test notification:", error)
                } else {
                    print("✅ Test notification scheduled in \(seconds)s")
                }
            }
        }
    }

    // Use a stable id so we can update/replace the same request.
    private static let dailyReminderID = "daily-reminder-20-42"

    /// Ask the user for notification permission (only prompts once).
    static func requestAuthorizationIfNeeded(completion: ((Bool) -> Void)? = nil) {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            switch settings.authorizationStatus {
            case .notDetermined:
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, _ in
                    DispatchQueue.main.async { completion?(granted) }
                }
            case .denied:
                DispatchQueue.main.async { completion?(false) }
            default:
                DispatchQueue.main.async { completion?(true) }
            }
        }
    }

    /// Schedule a single repeating notification every day at 10:15 AM.
    /// If one already exists with the same id, we replace it.
    static func scheduleDailyReminder(hour: Int = 20, minute: Int = 42) {
        // Build the content (what the user sees)
        let content = UNMutableNotificationContent()
        content.title = "Time to water your plants 🌱"
        content.body  = "A little sip keeps them happy. Check today’s reminders!"
        content.sound = .default
        // Optional: badge count (set to 1 here, or compute dynamically)
        content.badge = 1

        // Optional attachment (icon/image) — add an image named "NotificationPlant" to Assets.
        if let url = Bundle.main.url(forResource: "NotificationPlant", withExtension: "png") {
            if let attachment = try? UNNotificationAttachment(identifier: "plant-image", url: url, options: nil) {
                content.attachments = [attachment]
            }
        }

        // Trigger at 10:15 AM every day (local time)
        var date = DateComponents()
        date.hour = hour
        date.minute = minute
        let trigger = UNCalendarNotificationTrigger(dateMatching: date, repeats: true)

        // Remove any prior request with the same id to avoid duplicates
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [dailyReminderID])

        let request = UNNotificationRequest(identifier: dailyReminderID, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("⚠️ Failed to schedule daily reminder:", error)
            } else {
                print("✅ Daily reminder scheduled for \(hour):\(String(format: "%02d", minute))")
            }
        }
    }

    /// Remove the repeating 10:15 reminder.
    static func cancelDailyReminder() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [dailyReminderID])
    }

    /// Convenience: full setup (permission + schedule).
    static func setupDailyReminder() {
        requestAuthorizationIfNeeded { granted in
            guard granted else {
                print("⚠️ Notifications not granted. Consider showing an in-app prompt to enable in Settings.")
                return
            }
            scheduleDailyReminder()
        }
    }

    /// Open app's system settings so the user can enable notifications if denied.
    static func openAppSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
}
