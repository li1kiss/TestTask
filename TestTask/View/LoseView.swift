//
//  LoseView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct LoseView: View {
    let score: Int
    let bestScore: Int
    let onHome: () -> Void
    let onRestart: () -> Void
    
    var body: some View {
        ZStack{
            Color.black.opacity(0.8)
                .ignoresSafeArea()
            VStack(spacing: 20){
                Spacer()
                Text("You Lose!")
                    .textCase(.uppercase)
                    .multilineTextAlignment(.center)
                    .font(Font.custom("RubikMonoOne-Regular", size: 51))
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                VStack(spacing: 20){
                    ZStack{
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(hex: "#43B805").opacity(0.8))
                            .frame(height: 70)
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color(hex: "#006B1E"), lineWidth: 2)
                            .frame(height: 70)
                        HStack{
                            Text("SCORE")
                                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                                .foregroundColor(.white)
                            Spacer()
                            Text("\(score)")
                                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal,30)
                    }
                    
                    ZStack{
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(hex: "#43B805").opacity(0.8))
                            .frame(height: 70)
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color(hex: "#006B1E"), lineWidth: 2)
                            .frame(height: 70)
                        HStack{
                            Text("Best")
                                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                                .foregroundColor(.white)
                                .padding(10)
                            Spacer()
                            Text("\(bestScore)")
                                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal,30)
                    }
                }
                .padding(.horizontal,35)
                
                    Button(action: onHome) {
                        Text("Home")
                            .textCase(.uppercase)
                            .font(Font.custom("RubikMonoOne-Regular", size: 30))
                            .foregroundStyle(.white)
                            .underline()
                    }

                Button(action: onRestart) {
                Image("tryAgain")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250)
                    .padding(.top, 30)
                }
                
            }
            .padding(.bottom, 60)
        }
        .defaultButtonStyle()
    }
}

#Preview {
    LoseView(score: 45, bestScore: 200, onHome: {}, onRestart: {})
}
