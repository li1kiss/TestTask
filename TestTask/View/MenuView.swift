//
//  MenuView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 26/10/2025.
//

import SwiftUI

private struct MenuButton: View {
    let imageName: String
    let action: () -> Void
    let buttonSize: CGFloat

    var body: some View {
        Button(action: action) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: buttonSize)
        }
    }
}

struct MenuView: View {
    private let cornerRadius: CGFloat = 8
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var coinsManager: CoinsManager
    
    @State private var showProfile: Bool = false
    @State private var showSettings: Bool = false
    @State private var showLeaderboard: Bool = false
    @State private var showShop: Bool = false
    @State private var showPrivacyPolicy: Bool = false
    @State private var showTermsOfUse: Bool = false

    var body: some View {
            ZStack {
                Image("loadingBackground")
                    .resizable()
                    .ignoresSafeArea()

                GeometryReader { geometry in
                    let screenWidth = geometry.size.width
                    let buttonSize = min(screenWidth * 0.35, 150)
                    
                    VStack {
                        header
                        Spacer()
                        menuCard(buttonSize: buttonSize)
                        Spacer()
                    }
                }
            }
            .defaultButtonStyle()
            .navigationBarBackButtonHidden(true)
            .onAppear {
                coinsManager.refreshCoins()
            }
            .navigationDestination(isPresented: $showProfile) {
                ProfileView()
            }
            .navigationDestination(isPresented: $showSettings) {
                SettingsView()
            }
            .navigationDestination(isPresented: $showLeaderboard) {
                LeaderboardView()
            }
            .navigationDestination(isPresented: $showPrivacyPolicy) {
                PrivcyPolicyView()
            }
            .navigationDestination(isPresented: $showTermsOfUse) {
                TermsOfUseView()
            }
            .navigationDestination(isPresented: $showShop) {
                ShopView()
            }
    }


    private var header: some View {
        HStack {
            BackButton(action: { dismiss() })
            Spacer()
            CoinCounter(coins: coinsManager.coins)
                .padding(.trailing, 40)
        }
        .padding(.horizontal, 26)
        .padding(.top, 10)
    }

    private func menuCard(buttonSize: CGFloat) -> some View {
        ZStack {
            let fontSize = min(buttonSize * 0.13, 20)
  
            VStack(spacing: 15) {
                Text("Menu")
                    .font(.custom("RubikMonoOne-Regular", size: 30))
                    .foregroundStyle(.white)
                    .padding(.bottom, 10)

                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 15), count: 2), spacing: 15) {
                    MenuButton(imageName: "profile", action: { showProfile = true }, buttonSize: buttonSize)
                    MenuButton(imageName: "settings", action: { showSettings = true }, buttonSize: buttonSize)
                    MenuButton(imageName: "leaderboard", action: { showLeaderboard = true }, buttonSize: buttonSize)
                    
                    
                    Button(action: { showShop = true }) {
                        ZStack {
                            Image("ButtonBackground")
                                .resizable()
                                .scaledToFit()
                                .frame(width: buttonSize)
                            
                            Text("Shop")
                                .font(.custom("RubikMonoOne-Regular", size: fontSize))
                                .foregroundStyle(.white)
                        }
                    }
                    MenuButton(imageName: "privacyPolicy", action: { showPrivacyPolicy = true }, buttonSize: buttonSize)
                    MenuButton(imageName: "termOfUse", action: { showTermsOfUse = true }, buttonSize: buttonSize)
                    Button(action: { exitGame() }) {
                        ZStack {
                            Image("ButtonBackground")
                                .resizable()
                                .scaledToFit()
                                .frame(width: buttonSize)
                            
                            Text("Exit")
                                .font(.custom("RubikMonoOne-Regular", size: fontSize))
                                .foregroundStyle(.white)
                        }
                    }
                }
                
            }
            .padding()
            .padding(.vertical, 10)
            .background{
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color(hex: "#7A025A").opacity(0.8))
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)

            }
           
        }
        .padding(.horizontal, 26)
        .padding(.bottom, 26)
    }
    
    private func exitGame() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            exit(0)
        }
    }
}

#Preview {
    MenuView()
        .environmentObject(CoinsManager())
}
