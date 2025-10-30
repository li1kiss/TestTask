//
//  LevelModel.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct LevelConfig {
    let level: Int
    let targetScore: Int
    let timeLimit: Int
    let spawnInterval: Double
    let isUnlocked: Bool
    
    static let levels: [LevelConfig] = [
    
        LevelConfig(
            level: 1,
            targetScore: 150,
            timeLimit: 20,
            spawnInterval: 1.5,
            isUnlocked: true
        ),
        LevelConfig(
            level: 2,
            targetScore: 200,
            timeLimit: 60,
            spawnInterval: 1.3,
            isUnlocked: true
        ),
        LevelConfig(
            level: 3,
            targetScore: 250,
            timeLimit: 60,
            spawnInterval: 1.2,
            isUnlocked: true
        ),
        
        LevelConfig(
            level: 4,
            targetScore: 350,
            timeLimit: 45,
            spawnInterval: 1.0,
            isUnlocked: true
        ),
        LevelConfig(
            level: 5,
            targetScore: 450,
            timeLimit: 45,
            spawnInterval: 0.9,
            isUnlocked: true
        ),
        LevelConfig(
            level: 6,
            targetScore: 500,
            timeLimit: 45,
            spawnInterval: 0.8,
            isUnlocked: true
        ),
        
        // Рівень 7-9: Виклик
        LevelConfig(
            level: 7,
            targetScore: 600,
            timeLimit: 30,
            spawnInterval: 0.7,
            isUnlocked: false
        ),
        LevelConfig(
            level: 8,
            targetScore: 800,
            timeLimit: 30,
            spawnInterval: 0.6,
            isUnlocked: false
        ),
        LevelConfig(
            level: 9,
            targetScore: 1000,
            timeLimit: 30,
            spawnInterval: 0.5,
            isUnlocked: false
        ),
        
        LevelConfig(
            level: 10,
            targetScore: 1200,
            timeLimit: 20,
            spawnInterval: 0.4,
            isUnlocked: false
        ),
        LevelConfig(
            level: 11,
            targetScore: 1500,
            timeLimit: 20,
            spawnInterval: 0.3,
            isUnlocked: false
        ),
        LevelConfig(
            level: 12,
            targetScore: 1800,
            timeLimit: 20,
            spawnInterval: 0.2,
            isUnlocked: false
        )
    ]
}

