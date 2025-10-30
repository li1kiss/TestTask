//
//  LeaderboardView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct LeaderboardView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var leaderboardManager = LeaderboardManager()
    
    var body: some View {
        ZStack {
            Image("loadingBackground")
                .resizable()
                .ignoresSafeArea()
            VStack{
                header
                Spacer()
                leaderboard
                Spacer()
                
            }
        }
        .defaultButtonStyle()
        .navigationBarBackButtonHidden(true)
        .onAppear {
            leaderboardManager.refreshLeaderboard()
        }
    }
    
    private var header: some View {
        VStack{
            HStack {
                BackButton(action: { dismiss() })
                Spacer()
            }
            .padding(.horizontal, 26)
            .padding(.top, 10)
            
        }
    }
    
    private var leaderboard: some View {
        VStack(spacing: 0){
            Text("Leaderboard")
                .textCase(.uppercase)
                .font(Font.custom("RubikMonoOne-Regular", size: 28))
                .foregroundStyle(.white)
                .padding(.top,15)
            
            if leaderboardManager.players.isEmpty {
                Text("No players yet")
                    .font(Font.custom("RubikMonoOne-Regular", size: 18))
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.vertical, 30)
            } else {
                ForEach(leaderboardManager.players) { player in
                    LeaderboarRow(
                        username: player.username,
                        score: String(format: "%05d", player.totalScore),
                        avatar: player.avatar,
                        isCurrentUser: leaderboardManager.isCurrentUser(player)
                    )
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                }
            }
        }
        .padding(.vertical,10)
        .background{
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: "#7A025A").opacity(0.8))
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)
        }
        .padding(.horizontal, 25)
    }
}

struct LeaderboarRow: View {
    
    var username: String
    var score: String
    var avatar: String
    var isCurrentUser: Bool
    
    var body: some View {
        ZStack{
        
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(
                    isCurrentUser ?
                    LinearGradient(
                        colors: [
                            Color(hex: "#FFE500").opacity(0.9),
                            Color(hex: "#FF2B00").opacity(0.8)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ) :
                    LinearGradient(
                        colors: [Color(hex: "#FF6CD8").opacity(0.8)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 50)
            

            if isCurrentUser {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color(hex: "#FFE500"),
                                Color(hex: "#FF6CD8")
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 2.5
                    )
                    .frame(height: 50)
                    .shadow(color: Color(hex: "#FFE500").opacity(0.6), radius: 8, x: 0, y: 0)
            }
            
            HStack(spacing: 12){
                ZStack {
                    Image("profileBackground")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 45)
                    
                    Image(avatar)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 35, height: 35)
                }

                Text(username)
                    .font(Font.custom("RubikMonoOne-Regular", size: 18))
                    .foregroundColor(isCurrentUser ? .white : .white)
                
                Spacer()
                
                Text(score)
                    .font(Font.custom("RubikMonoOne-Regular", size: 18))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 10)
        }
    }
}

#Preview {
    LeaderboardView()
}

#Preview {
    VStack {
        LeaderboarRow(username: "TestPlayer", score: "123405", avatar: "chick1", isCurrentUser: true)
        LeaderboarRow(username: "OtherPlayer", score: "005000", avatar: "chick2", isCurrentUser: false)
    }
    .padding()
    .background(Color.black)
}
