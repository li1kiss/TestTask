//
//  HowToPlayView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct HowToPlayView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Image("loadingBackground")
                .resizable()
                .ignoresSafeArea()
            VStack(spacing:0){
                howToPlay
                
                Button(action: {dismiss()}){
                    ZStack {
                        Image("ButtonBackground")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200)
                        
                        Text("Ok")
                            .font(.custom("RubikMonoOne-Regular", size: 30))
                            .foregroundStyle(.white)
                            
                    }
                    .padding(.bottom)
                }
                .defaultButtonStyle()
            }
            .padding(.horizontal, 26)
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private var howToPlay: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 20) {
                Text("HOW TO PLAY")
                    .font(Font.custom("RubikMonoOne-Regular", size: 28))
                    .foregroundStyle(.white)
                    .padding(.top, 20)
                    .padding(.bottom, 10)
                
                VStack(alignment: .leading, spacing: 16) {
                    ruleSection(
                        title: "🎯 BASIC MECHANICS",
                        content: "Tap on eggs that appear on the screen. Each egg gives points depending on its type."
                    )
                    
                    ruleSection(
                        title: "⏱️ LEVELS & TIME",
                        content: "You have a limited time to reach the required score. If you succeed - level completed! If not - try again."
                    )
                    
                    ruleSection(
                        title: "💰 GOLD",
                        content: "Golden Egg gives you 1 gold. Collect gold to buy new egg types in the shop!"
                    )
                    
                    ruleSection(
                        title: "🛒 SHOP",
                        content: "Buy new egg types with gold. The more expensive the egg - the more points it gives! Purchased eggs will appear in all future rounds."
                    )
                    
                    ruleSection(
                        title: "📊 EGG SCORES",
                        content: eggScoresContent
                    )
                    
                    ruleSection(
                        title: "🔓 UNLOCKING LEVELS",
                        content: "Each level has a hidden score target. If your best result exceeds this target - the next level will be unlocked!"
                    )
                    
                    ruleSection(
                        title: "⏸️ PAUSE",
                        content: "You can pause the game at any moment. Time will stop, and you can continue from the same point."
                    )
                    
                    ruleSection(
                        title: "📈 RESULTS",
                        content: "Track your total score in Leaderboard, current attempt score, and best result for each level."
                    )
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background{
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: "#7A025A").opacity(0.8))
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)
        }
        .padding(.vertical, 35)
    }
    
    private func ruleSection(title: String, content: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(Font.custom("RubikMonoOne-Regular", size: 18))
                .foregroundStyle(Color(hex: "#FFE500"))
            
            Text(content)
                .font(Font.custom("RubikMonoOne-Regular", size: 14))
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 8)
    }
    
    private var eggScoresContent: String {
        var content = ""
        for eggType in EggType.allCases {
            let name = eggType.displayName
            let score = eggType.scoreValue
            let gold = eggType.goldValue > 0 ? " + \(eggType.goldValue) gold" : ""
            content += "• \(name): \(score) points\(gold)\n"
        }
        return content.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
}

#Preview {
    HowToPlayView()
}
