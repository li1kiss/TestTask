//
//  LevelProgressManager.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import Foundation
import Combine

class LevelProgressManager: ObservableObject {
    private let userDefaults = UserDefaults.standard
    private let bestScoreKeyPrefix = "bestScore_level_"
    
    func updateLevelResult(level: Int, score: Int) {
        let key = "\(bestScoreKeyPrefix)\(level)"
        let currentBest = userDefaults.integer(forKey: key)
        
        if score > currentBest {
            userDefaults.set(score, forKey: key)
        }
    }
    
    func getBestScore(for level: Int) -> Int {
        let key = "\(bestScoreKeyPrefix)\(level)"
        return userDefaults.integer(forKey: key)
    }
    
    func isLevelUnlocked(_ level: Int) -> Bool {
        if level == 1 { return true }
        
        let previousLevel = level - 1
        let previousBestScore = getBestScore(for: previousLevel)
        let requiredScore = LevelConfig.levels[previousLevel - 1].targetScore
        
        return previousBestScore >= requiredScore
    }
}
