//
//  CoinCounter.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 26/10/2025.
//

import SwiftUI

struct CoinCounter: View {
    var coins: Int


    private let width:  CGFloat = 250 / 3
    private let height: CGFloat = 100  / 3

    private var coinSize: CGFloat { height * 1.5 }
    
    private var formattedCoins: String {
        if coins < 1000 {
            return "\(coins)"
        } else {
            let thousands = coins / 1000
            return "\(thousands)k"
        }
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: height/2, style: .continuous)
                .fill(Color(hex: "#FF8E03"))
                .overlay(
                    RoundedRectangle(cornerRadius: height/2, style: .continuous)
                        .stroke(Color(hex: "#FF2B00"), lineWidth: 1)
                )

            HStack{
                Text(formattedCoins)
                    .font(.custom("RubikMonoOne-Regular", size: height * 0.4))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, height * 0.4)
            .padding(.leading, coinSize * 0.05)
        }
        .frame(width: width, height: height)

        
        .overlay(alignment: .trailing) {
            Image("coin")
                .resizable()
                .scaledToFit()
                .frame(width: coinSize, height: coinSize)
                .offset(x: coinSize / 2 )
        }
        
    }
}

#Preview {
    CoinCounter(coins: 14)
}

