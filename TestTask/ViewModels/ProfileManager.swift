//
//  ProfileManager.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 29/10/2025.
//

import Foundation
import SwiftUI
import Combine

class ProfileManager: ObservableObject {
    @Published var username: String = ""
    @Published var email: String = ""
    @Published var currentAvatarIndex: Int = 0
    @Published var isLoading: Bool = true
    
    private let availableAvatars = ["chick1", "chick2"]
    
    var currentAvatar: String {
        availableAvatars[currentAvatarIndex]
    }
    
    private let userDefaults = UserDefaults.standard
    private let usernameKey = "userUsername"
    private let emailKey = "userEmail"
    private let avatarKey = "userAvatar"
    
    init() {
        loadUserData()
    }
    
    func loadUserData() {
        isLoading = true
        username = userDefaults.string(forKey: usernameKey) ?? ""
        email = userDefaults.string(forKey: emailKey) ?? ""
        
        let savedAvatarName = userDefaults.string(forKey: avatarKey) ?? availableAvatars[0]
        if let index = availableAvatars.firstIndex(of: savedAvatarName) {
            currentAvatarIndex = index
        } else {
            currentAvatarIndex = 0
        }
        
        isLoading = false
    }
    
    func saveUsername() {
        guard !isLoading else { return }
        userDefaults.set(username, forKey: usernameKey)
    }
    
    func saveEmail() {
        guard !isLoading else { return }
        userDefaults.set(email, forKey: emailKey)
    }
    
    func saveAll() {
        userDefaults.set(username, forKey: usernameKey)
        userDefaults.set(email, forKey: emailKey)
        userDefaults.set(currentAvatar, forKey: avatarKey)
    }
    
    func switchAvatar() {
        currentAvatarIndex = (currentAvatarIndex + 1) % availableAvatars.count
    }
}

