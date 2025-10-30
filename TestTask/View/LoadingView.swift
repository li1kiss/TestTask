//
//  LoadingView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 24/10/2025.
//

import SwiftUI

struct LoadingView: View {
    @State private var progressValue: Double = 0.0
    @State private var showMain: Bool = false
    @State private var timer: Timer?
    @State private var glowAnimation: Double = 0.0
    
    var body: some View {
        NavigationStack {
            ZStack{
                Image("loadingBackground")
                    .resizable()
                    .ignoresSafeArea()
                VStack{
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(
                                RadialGradient(
                                    colors: [
                                        Color(hex: "#FFE500").opacity(0.3 + glowAnimation * 0.3),
                                        Color(hex: "#FF6CD8").opacity(0.2 + glowAnimation * 0.2),
                                        Color.clear
                                    ],
                                    center: .center,
                                    startRadius: 20,
                                    endRadius: 100
                                )
                            )
                            .frame(width: 200 + glowAnimation * 30, height: 200 + glowAnimation * 30)
                            .blur(radius: 20)
                        
                        Circle()
                            .fill(
                                RadialGradient(
                                    colors: [
                                        Color(hex: "#FFE500").opacity(0.15 + glowAnimation * 0.15),
                                        Color.clear
                                    ],
                                    center: .center,
                                    startRadius: 30,
                                    endRadius: 80
                                )
                            )
                            .frame(width: 160 + glowAnimation * 20, height: 160 + glowAnimation * 20)
                            .blur(radius: 15)
                        
                        Image("chick1")
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(1)
                            .shadow(color: Color(hex: "#FFE500").opacity(0.5 + glowAnimation * 0.3), radius: 30 + glowAnimation * 15, x: 0, y: 0)
                    }
                    .offset(y: 20)
                }
                VStack{
                    Spacer()
                    GradientProgressBarView(value: progressValue, height: 50)
                        .padding(.horizontal,30)
                        .padding(.bottom, 50)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                startProgressAnimation()
                startGlowAnimation()
            }
            .onDisappear {
                timer?.invalidate()
            }
            .navigationDestination(isPresented: $showMain) {
                MainView()
            }
            .navigationBarHidden(true)
        }
    }
    
    private func startProgressAnimation() {
        let totalDuration: TimeInterval = 5.0
        let updateInterval: TimeInterval = 0.1
        let totalSteps = Int(totalDuration / updateInterval)
        let stepValue = 1.0 / Double(totalSteps)
        
        var currentStep = 0
        
        timer = Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { timer in
            currentStep += 1
            
            withAnimation(.linear(duration: updateInterval)) {
                progressValue = min(Double(currentStep) * stepValue, 1.0)
            }
            
            if currentStep >= totalSteps {
                timer.invalidate()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    showMain = true
                }
            }
        }
    }
    
    private func startGlowAnimation() {
        withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
            glowAnimation = 1.0
        }
    }
}

#Preview {
    LoadingView()
}
