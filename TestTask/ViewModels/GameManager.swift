//
//  GameManager.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI
import Combine

class GameManager: ObservableObject {
    @Published var isPaused: Bool = false
    @Published var showWinView: Bool = false
    @Published var showLoseView: Bool = false
    @Published var eggs: [Egg] = []
    @Published var coins: Int = 0 {
        didSet {
            saveCoins()
        }
    }
    @Published var score: Int = 0
    @Published var totalScore: Int = 0 {
        didSet {
            saveTotalScore()
        }
    }
    
    private let levelConfig: LevelConfig
    private let progressManager: LevelProgressManager
    private var gameTimer: Timer?
    private var levelTimer: Timer?
    private var timeRemaining: Int = 0
    private let minDistance: CGFloat = 50
    private let maxAttempts = 50
    private let eggLifetime: TimeInterval = 5.0
    private var pauseStartDate: Date?
    
    private let userDefaults = UserDefaults.standard
    private let scoreKey = "gameScore"
    private let totalScoreKey = "totalScore"
    private let coinsKey = "coins"
    private let purchasedEggsKey = "purchasedEggs"
    
    init(levelConfig: LevelConfig, progressManager: LevelProgressManager = LevelProgressManager()) {
        self.levelConfig = levelConfig
        self.progressManager = progressManager
        self.timeRemaining = levelConfig.timeLimit
        loadTotalScore()
        loadCoins()
    }
    
    func startGame() {


        gameTimer?.invalidate()
        gameTimer = nil
        levelTimer?.invalidate()
        levelTimer = nil
    
        score = 0
        isPaused = false
        pauseStartDate = nil
        timeRemaining = levelConfig.timeLimit
        
        gameTimer = Timer.scheduledTimer(withTimeInterval: levelConfig.spawnInterval, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.spawnEgg()
            }
        }
        
        levelTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.updateLevelTimer()
            }
        }
    }
    
    func pauseGame() {
        guard !isPaused else { return }
        
        isPaused = true
        pauseStartDate = Date()
        gameTimer?.fireDate = Date.distantFuture
        levelTimer?.fireDate = Date.distantFuture
    }

    func resumeGame() {
        guard isPaused else { return }
        guard let pauseStart = pauseStartDate else { return }
        isPaused = false
        let pauseDuration = Date().timeIntervalSince(pauseStart)
        
        if let gameTimer = gameTimer {
            gameTimer.fireDate = Date().addingTimeInterval(pauseDuration)
        }
        if let levelTimer = levelTimer {
            levelTimer.fireDate = Date().addingTimeInterval(pauseDuration)
        }
        
        pauseStartDate = nil
    }
    
    func togglePause() {
        if isPaused {
            resumeGame()
        } else {
            pauseGame()
        }
    }
    
    func tapEgg(_ egg: Egg) {
        score += egg.scoreValue
        totalScore += egg.scoreValue
        coins += egg.goldValue
        eggs.removeAll { $0.id == egg.id }
        
        if score >= levelConfig.targetScore {
            endLevel()
        }
    }
    
    func resetGame() {
        eggs.removeAll()
        showWinView = false
        showLoseView = false
        isPaused = false
        startGame()
    }
    
    private func updateLevelTimer() {
        timeRemaining -= 1
        if timeRemaining <= 0 {
            endLevel()
        }
    }
    
    private func endLevel() {
        gameTimer?.invalidate()
        gameTimer = nil
        levelTimer?.invalidate()
        levelTimer = nil

        guard !showWinView && !showLoseView else { return }

        if score >= levelConfig.targetScore {
            progressManager.updateLevelResult(level: levelConfig.level, score: score)
            showWinView = true
        } else {
            progressManager.updateLevelResult(level: levelConfig.level, score: score)
            showLoseView = true
        }
    }
    
    private func spawnEgg() {
        let position = findFreePosition()
        
        let availablePurchasedEggs = getAvailablePurchasedEggs()
        let randomType = availablePurchasedEggs.randomElement() ?? .egg1
        let randomRotation = Double.random(in: -80...80)
        
        let newEgg = Egg(
            position: position,
            createdAt: Date(),
            type: randomType,
            rotation: randomRotation
        )
        
        eggs.append(newEgg)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + eggLifetime) { [weak self] in
            self?.eggs.removeAll { $0.id == newEgg.id }
        }
    }
    
    private func findFreePosition() -> CGPoint {
        var attempts = 0
        var position: CGPoint
        var isValidPosition = false
        
        repeat {
            position = CGPoint(
                x: CGFloat.random(in: 100...(UIScreen.main.bounds.width - 100)),
                y: CGFloat.random(in: 150...(UIScreen.main.bounds.height - 200))
            )
            
            isValidPosition = eggs.allSatisfy { egg in
                let distance = calculateDistance(between: position, and: egg.position)
                return distance >= minDistance
            }
            
            attempts += 1
        } while !isValidPosition && attempts < maxAttempts
        
        return position
    }
    
    private func calculateDistance(between point1: CGPoint, and point2: CGPoint) -> CGFloat {
        let dx = point1.x - point2.x
        let dy = point1.y - point2.y
        return sqrt(dx * dx + dy * dy)
    }
    
    private func saveTotalScore() {
        userDefaults.set(totalScore, forKey: totalScoreKey)
    }
    
    private func loadTotalScore() {
        totalScore = userDefaults.integer(forKey: totalScoreKey)
    }
    
    private func saveCoins() {
        userDefaults.set(coins, forKey: coinsKey)
    }
    
    private func loadCoins() {
        if userDefaults.object(forKey: coinsKey) == nil {
            coins = 1000
            saveCoins()
        } else {
            coins = userDefaults.integer(forKey: coinsKey)
        }
    }
    
    private func getAvailablePurchasedEggs() -> [EggType] {
        let purchasedEggs = userDefaults.array(forKey: purchasedEggsKey) as? [Int] ?? []
        let purchasedEggTypes = purchasedEggs.compactMap { EggType(rawValue: $0) }
        
        let defaultEggs: [EggType] = [.egg1, .egg2]
        
        return defaultEggs + purchasedEggTypes
    }
    
    deinit {
        gameTimer?.invalidate()
    }
}

