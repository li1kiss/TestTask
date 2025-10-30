//
//  PauseView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct PauseView: View {
    let onHome: () -> Void
    let onRestart: () -> Void
    var body: some View {
        ZStack{
            Color.black.opacity(0.8)
                .ignoresSafeArea()
            VStack(spacing: 60){
                Spacer()
                Text("Paused")
                    .textCase(.uppercase)
                    .font(Font.custom("RubikMonoOne-Regular", size: 60))
                    .foregroundStyle(.white)
                
                HStack{
                    Button(action: onHome){
                        Text("Home")
                            .textCase(.uppercase)
                            .font(Font.custom("RubikMonoOne-Regular", size: 30))
                            .foregroundStyle(.white)
                            .underline()
                    }
                    
                    Spacer()
                    Button(action: onRestart){
                        Text("restart")
                            .textCase(.uppercase)
                            .font(Font.custom("RubikMonoOne-Regular", size: 30))
                            .foregroundStyle(.white)
                            .underline()
                    }
                }
                .padding(.horizontal,40)
                
               Image("play")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250)
                    .padding(.top, 60)
            }
            .padding(.bottom, 70)
        }
    }
}

