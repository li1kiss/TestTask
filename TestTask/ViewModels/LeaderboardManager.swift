//
//  LeaderboardManager.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 29/10/2025.
//

import Foundation
import Combine

struct LeaderboardPlayer: Identifiable {
    let id = UUID()
    let username: String
    let totalScore: Int
    let avatar: String
}

class LeaderboardManager: ObservableObject {
    @Published var players: [LeaderboardPlayer] = []
    
    private let userDefaults = UserDefaults.standard
    private let usernameKey = "userUsername"
    private let emailKey = "userEmail"
    private let avatarKey = "userAvatar"
    private let totalScoreKey = "totalScore"
    private let availableAvatars = ["chick1", "chick2"]
    
    private let mockPlayers: [LeaderboardPlayer] = [
        LeaderboardPlayer(username: "ProGamer", totalScore: 15420, avatar: "chick1"),
        LeaderboardPlayer(username: "EggMaster", totalScore: 12350, avatar: "chick2"),
        LeaderboardPlayer(username: "Champion", totalScore: 11200, avatar: "chick1"),
        LeaderboardPlayer(username: "SpeedRunner", totalScore: 9850, avatar: "chick2"),
        LeaderboardPlayer(username: "GoldenEgg", totalScore: 8750, avatar: "chick1"),
        LeaderboardPlayer(username: "EggHunter", totalScore: 7200, avatar: "chick2")
    ]
    
    init() {
        loadLeaderboard()
    }
    
    func loadLeaderboard() {
        let username = userDefaults.string(forKey: usernameKey) ?? "Player"
        let totalScore = userDefaults.integer(forKey: totalScoreKey)
        let savedAvatar = userDefaults.string(forKey: avatarKey) ?? availableAvatars[0]
        
        let currentPlayer = LeaderboardPlayer(
            username: username.isEmpty ? "Player" : username,
            totalScore: totalScore,
            avatar: savedAvatar
        )
        
        var allPlayers = mockPlayers + [currentPlayer]
        allPlayers.sort { $0.totalScore > $1.totalScore }
        
        players = allPlayers
    }
    
    func refreshLeaderboard() {
        loadLeaderboard()
    }
    
    func getCurrentUsername() -> String {
        let username = userDefaults.string(forKey: usernameKey) ?? "Player"
        return username.isEmpty ? "Player" : username
    }
    
    func isCurrentUser(_ player: LeaderboardPlayer) -> Bool {
        return player.username == getCurrentUsername()
    }
}

