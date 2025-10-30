//
//  WinView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 28/10/2025.
//

import SwiftUI

struct WinView: View {
    let score: Int
    let bestScore: Int
    let onHome: () -> Void
    let onNext: () -> Void
    let onRestart: () -> Void
    
    var body: some View {
        ZStack{
            Color.black.opacity(0.8)
                .ignoresSafeArea()
            VStack(spacing: 20){
                Spacer()
                Text("You Win!")
                    .textCase(.uppercase)
                    .font(Font.custom("RubikMonoOne-Regular", size: 51))
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                VStack{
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
                            Text("\(score)")
                                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal,30)
                    }
                }
                .padding(.horizontal,35)
                
                HStack{
                    Button(action: onHome) {
                        Text("Home")
                            .textCase(.uppercase)
                            .font(Font.custom("RubikMonoOne-Regular", size: 30))
                            .foregroundStyle(.white)
                            .underline()
                    }
                    
                    Spacer()
                    
                    Button(action: onRestart) {
                        Text("restart")
                            .textCase(.uppercase)
                            .font(Font.custom("RubikMonoOne-Regular", size: 30))
                            .foregroundStyle(.white)
                            .underline()
                    }
                }
                .padding(.horizontal,40)
                Button(action: onNext) {
                    Image("next")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 250)
                        .padding(.top, 30)
                }
                .padding(.bottom, 60)
            }
        }
        .defaultButtonStyle()
    }
}

#Preview {
    WinView(score: 150, bestScore: 200, onHome: {}, onNext: {}, onRestart: {})
}
