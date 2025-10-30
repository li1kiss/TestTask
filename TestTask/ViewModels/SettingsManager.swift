//
//  SettingsManager.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 29/10/2025.
//

import Foundation
import Combine

class SettingsManager: ObservableObject {
    @Published var sound: Bool = true
    @Published var notification: Bool = true
    @Published var vibration: Bool = true
    
    private let userDefaults = UserDefaults.standard
    private let soundKey = "settingSound"
    private let notificationKey = "settingNotification"
    private let vibrationKey = "settingVibration"
    
    init() {
        loadSettings()
    }
    
    func loadSettings() {
        sound = userDefaults.object(forKey: soundKey) as? Bool ?? true
        notification = userDefaults.object(forKey: notificationKey) as? Bool ?? true
        vibration = userDefaults.object(forKey: vibrationKey) as? Bool ?? true
    }
    
    func saveAllSettings() {
        userDefaults.set(sound, forKey: soundKey)
        userDefaults.set(notification, forKey: notificationKey)
        userDefaults.set(vibration, forKey: vibrationKey)
    }
}

