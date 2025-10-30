//
//  LevelsView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 26/10/2025.
//

import SwiftUI

struct LevelsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var coinsManager: CoinsManager
    @State private var showGame: Bool = false
    @State private var selectedLevel: LevelConfig?
    @StateObject private var progressManager = LevelProgressManager()
    
    var body: some View {
            ZStack{
                Image("loadingBackground")
                    .resizable()
                    .ignoresSafeArea()
                VStack{
                    HStack{
                        BackButton(action: { dismiss() })
                        Spacer()
                        CoinCounter(coins: coinsManager.coins)
                            .padding(.trailing, 40)
                    }
                    .padding(.horizontal, 26)
                    .padding(.top, 10)
                    
                    Text("Change Lavel")
                        .textCase(.uppercase)
                        .foregroundStyle(.white)
                        .font(Font.custom("RubikMonoOne-Regular", size: 27))
                    Spacer()
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 20), count: 3), spacing: 20) {
                        ForEach(LevelConfig.levels, id: \.level) { levelConfig in
                            LevelButton(
                                levelConfig: levelConfig,
                                isUnlocked: progressManager.isLevelUnlocked(levelConfig.level)
                            ) {
                                selectedLevel = levelConfig
                                showGame = true
                            }
                        }
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 40)
                    
                    Spacer()
                }
            }
            .defaultButtonStyle()
            .navigationBarHidden(true)
            .onAppear {
                coinsManager.refreshCoins()
            }
            .onChange(of: showGame) { _ in
                coinsManager.refreshCoins()
            }
            .navigationDestination(isPresented: $showGame) {
                if let levelConfig = selectedLevel {
                    GameView(levelConfig: levelConfig, progressManager: progressManager)
                }
            }
    }
}

struct LevelButton: View {
    let levelConfig: LevelConfig
    let isUnlocked: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack{
                Image("levelBackgroundButton")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
                if !isUnlocked{
                    Spacer()
                    Image(systemName: "lock.fill")
                        .font(Font.custom("RubikMonoOne-Regular", size: 24))
                        .foregroundStyle(.black.opacity(0.6))
                }else{
                    Text("\(levelConfig.level)")
                        .font(Font.custom("RubikMonoOne-Regular", size: 24))
                        .foregroundColor(.white)
                }
            }
            .overlay(content: {
                VStack{
                }
            })
            .saturation(isUnlocked ? 1 : 0)
        }
        .disabled(!isUnlocked)
    }
}


#Preview {
    LevelsView()
        .environmentObject(CoinsManager())
}

#Preview("LevelButton – level 1") {
    ZStack {
        Color.black.ignoresSafeArea()
        LevelButton(levelConfig: LevelConfig.levels[0], isUnlocked: true) {}
    }
}

#Preview("LevelButton – locked") {
    ZStack {
        Color.black.ignoresSafeArea()
        LevelButton(levelConfig: LevelConfig.levels[6], isUnlocked: false) {}
    }
}
