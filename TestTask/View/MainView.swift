//
//  MainView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 25/10/2025.
//

import SwiftUI

struct MainView: View {
    @StateObject private var coinsManager = CoinsManager()
    @State private var showLevels: Bool = false
    @State private var showMenu: Bool = false
    @State private var showHowToPlay: Bool = false
    @State private var glowAnimation: Double = 0.0
    
    var body: some View {
            ZStack{
                Image("loadingBackground")
                    .resizable()
                    .ignoresSafeArea()
                VStack{
                    Spacer()
                    ZStack {
                        
                        Image("chick1")
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(0.85)
                            .shadow(color: Color(hex: "#FA0").opacity(0.5 + glowAnimation * 0.3), radius: 30 + glowAnimation * 15, x: 0, y: 0)
                    }
                    .offset(y: -30)
                }
                VStack{
                    Spacer()
                    Button{
                        showLevels = true
                    }label:{
                        Image("play")
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(0.7)
                    }
                }
                VStack{
                    HStack{
                        Button{
                            showHowToPlay = true
                        }label:{
                            Image("info")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80)
                        }

                        Spacer()
                        
                        Button{
                            showMenu = true
                        }label: {
                            Image("menu")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80)
                        }
                        
                    }
          
                    .padding(.horizontal, 26)
                    .padding(.top, 10)
                    Spacer()
                }

            }
            .defaultButtonStyle()
            .onAppear {
                startGlowAnimation()
            }
            .navigationDestination(isPresented: $showLevels) {
                LevelsView()
                    .environmentObject(coinsManager)
            }
            .navigationDestination(isPresented: $showMenu) {
                MenuView()
                    .environmentObject(coinsManager)
            }
            .navigationDestination(isPresented: $showHowToPlay) {
                HowToPlayView()
            }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }
    
    private func startGlowAnimation() {
        withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
            glowAnimation = 1.0
        }
    }
}

#Preview {
    MainView()
}
