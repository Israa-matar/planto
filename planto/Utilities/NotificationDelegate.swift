//
//  NotificationDelegate.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import UserNotifications
import UIKit

final class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
    static let shared = NotificationDelegate()

    // Show notifications even when the app is in the foreground
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        // .banner for iOS 14+, .list shows in Notification Center, .sound plays audio
        completionHandler([.banner, .list, .sound])
    }

    // (Optional) handle taps on the notification
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        // You can deep-link into a screen if needed
        completionHandler()
    }
}
