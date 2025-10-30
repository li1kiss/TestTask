//
//  GameView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct GameView: View {
    
    let levelConfig: LevelConfig
    let progressManager: LevelProgressManager
    @StateObject private var gameManager: GameManager
    @Environment(\.dismiss) private var dismiss
    @State private var nextLevelConfig: LevelConfig?
    @State private var showNextLevel: Bool = false
    @State private var autoTransitionScheduled: Bool = false
    
    var nextLevel: LevelConfig? {
        let currentIndex = LevelConfig.levels.firstIndex { $0.level == levelConfig.level } ?? -1
        if currentIndex >= 0 && currentIndex < LevelConfig.levels.count - 1 {
            let nextIndex = currentIndex + 1
            let nextLevel = LevelConfig.levels[nextIndex]
            if progressManager.isLevelUnlocked(nextLevel.level) {
                return nextLevel
            }
        }
        return nil
    }
    
    init(levelConfig: LevelConfig, progressManager: LevelProgressManager) {
        self.levelConfig = levelConfig
        self.progressManager = progressManager
        self._gameManager = StateObject(wrappedValue: GameManager(levelConfig: levelConfig, progressManager: progressManager))
    }
    
    var body: some View {
        ZStack {
            Image("gameBackground")
                .resizable()
                .ignoresSafeArea()
            
            VStack{
                CoinCounter(coins: gameManager.coins)
                    .offset(x: -10)
                    .padding(.top, 17)

                Spacer()
            }
            
            VStack{
                HStack{
                    Spacer()
                    Button{
                        gameManager.togglePause()
                    }label: {
                        Image("pause")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80)
                            .padding(.trailing, 26)
                            .padding(.top, 10)
                    }
                }
                Spacer()
            }
            
            ForEach(gameManager.eggs, id: \.id) { egg in
                Button {
                    gameManager.tapEgg(egg)
                } label: {
                    Image(egg.assetName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                        .rotationEffect(.degrees(egg.rotation))
                }
                .position(egg.position)
            }
            
            if gameManager.isPaused {
                PauseView(onHome: {dismiss()}, onRestart: {gameManager.resetGame()})
            }
            
            if gameManager.showWinView {
                WinView(
                    score: gameManager.score,
                    bestScore: progressManager.getBestScore(for: levelConfig.level),
                    onHome: {
                        dismiss()
                        dismiss()
                    },
                    onNext: {
                        autoTransitionScheduled = false
                        if let next = nextLevel {
                            nextLevelConfig = next
                            showNextLevel = true
                        } else {
                            dismiss()
                        }
                    },
                    onRestart: {
                        autoTransitionScheduled = false
                        gameManager.resetGame()
                    }
                )
                .onAppear {
                    if let next = nextLevel, !autoTransitionScheduled {
                        autoTransitionScheduled = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                            nextLevelConfig = next
                            showNextLevel = true
                        }
                    }
                }
            }
            
            if gameManager.showLoseView {
                LoseView(
                    score: gameManager.score,
                    bestScore: progressManager.getBestScore(for: levelConfig.level),
                    onHome: {
                        dismiss()
                    },
                    onRestart: {
                        gameManager.resetGame()
                    }
                )
            }
        }
        .onAppear {
            gameManager.startGame()
        }
        .onDisappear {
            gameManager.pauseGame()
        }
        .onChange(of: gameManager.showWinView) { isShowing in
            if !isShowing {
                autoTransitionScheduled = false
            }
        }
        .navigationBarBackButtonHidden()
        .navigationDestination(isPresented: $showNextLevel) {
            if let nextLevel = nextLevelConfig {
                GameView(levelConfig: nextLevel, progressManager: progressManager)
            }
        }
    }
}

#Preview {
    GameView(levelConfig: LevelConfig.levels[0], progressManager: LevelProgressManager())
}
