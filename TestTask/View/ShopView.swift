//
//  ShopView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 29/10/2025.
//

import SwiftUI

extension EggType {
    var shopPrice: Int {
        switch self {
        case .egg1: return 0
        case .egg2: return 0
        case .egg3: return 500
        case .egg4: return 750
        case .egg5: return 1000
        case .egg6: return 1500
        case .egg7: return 2000
        case .egg8: return 2500
        case .egg9: return 3250
        case .egg10: return 4000
        case .egg11: return 5000
        }
    }
    
    var isAvailableInShop: Bool {
        return self != .egg1 && self != .egg2
    }
}

private struct ShopItem: View {
    let eggType: EggType
    let price: Int
    let availableCoins: Int
    let isPurchased: Bool
    let action: () -> Void
    let cardSize: CGSize
    
    private var isAffordable: Bool {
        !isPurchased && availableCoins >= price
    }
    
    private var imageSize: CGFloat {
        cardSize.width * 0.57
    }
    
    private var priceFontSize: CGFloat {
        min(cardSize.width * 0.143, 20)
    }
    
    private var ownedFontSize: CGFloat {
        min(cardSize.width * 0.129, 18)
    }
    
    private var scoreFontSize: CGFloat {
        min(cardSize.width * 0.1, 14)
    }
    
    private var coinIconSize: CGFloat {
        min(cardSize.width * 0.143, 20)
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(eggType.assetName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: imageSize)
                    .saturation(isPurchased ? 1 : (isAffordable ? 1 : 0.3))
                    .opacity(isPurchased ? 1 : (isAffordable ? 1 : 0.6))
                
                VStack(spacing: 4) {
                    if !isPurchased {
                        HStack(spacing: 4) {
                            Image("coin")
                                .resizable()
                                .scaledToFit()
                                .frame(width: coinIconSize, height: coinIconSize)
                            Text("\(price)")
                                .font(.custom("RubikMonoOne-Regular", size: priceFontSize))
                                .foregroundStyle(isAffordable ? .white : .gray)
                        }
                    } else {
                        Text("OWNED")
                            .font(.custom("RubikMonoOne-Regular", size: ownedFontSize))
                            .foregroundStyle(.green)
                    }
                    
                    Text("Score: \(eggType.scoreValue)")
                        .font(.custom("RubikMonoOne-Regular", size: scoreFontSize))
                        .foregroundStyle(.white.opacity(0.7))
                }
                .padding(.bottom, 10)
            }
            .padding(.top, 20)
            .padding(.bottom, 10)
            .frame(width: cardSize.width * 0.875, height: cardSize.height)
            .background{
                ZStack {
                    if isPurchased {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(hex: "#43B805").opacity(0.9),
                                        Color(hex: "#2A7A04").opacity(0.9)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                        
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .stroke(
                                LinearGradient(
                                    colors: [
                                        Color(hex: "#FFE500"),
                                        Color(hex: "#43B805")
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2.5
                            )
                            .shadow(color: Color(hex: "#43B805").opacity(0.6), radius: 8, x: 0, y: 0)
                    } else {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(hex: "#FF2B00"),
                                        Color(hex: "#FFE500")
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                                .opacity(isAffordable ? 0.9 : 0.4)
                            )
                        
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .stroke(
                                LinearGradient(
                                    colors: [
                                        Color(hex: "#FF6CD8"),
                                        Color(hex: "#FFE500"),
                                        Color(hex: "#FF6CD8")
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2.5
                            )
                            .shadow(color: Color(hex: "#FF6CD8").opacity(isAffordable ? 0.6 : 0.2), radius: 8, x: 0, y: 0)
                    }
                }
            }
            .frame(width: cardSize.width, height: cardSize.height)
        }
        .disabled(isPurchased ? false : !isAffordable)
    }
}

struct ShopView: View {
    private let cornerRadius: CGFloat = 8
    @Environment(\.dismiss) private var dismiss
    @StateObject private var shopManager = ShopManager()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Image("loadingBackground")
                    .resizable()
                    .ignoresSafeArea()
                
                GeometryReader { geometry in
                    let screenWidth = geometry.size.width
                    let cardWidth = min(screenWidth * 0.4, 160)
                    let cardHeight = min(screenWidth * 0.45, 180)
                    let cardSize = CGSize(width: cardWidth, height: cardHeight)
                    
                    VStack {
                        header
                        shopCards(cardSize: cardSize)
                        Spacer()
                    }
                }
            }
            .defaultButtonStyle()
            .navigationBarBackButtonHidden(true)
        }
    }
    
    private var header: some View {
        HStack {
            BackButton(action: { dismiss() })
            Spacer()
            CoinCounter(coins: shopManager.coins)
                .padding(.trailing, 40)
        }
        .padding(.horizontal, 26)
        .padding(.top, 10)
    }
    
    private func shopCards(cardSize: CGSize) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(Color(hex: "#7A025A").opacity(0.8))
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)
            
            VStack{
                Text("Shop")
                    .font(.custom("RubikMonoOne-Regular", size: 30))
                    .foregroundStyle(.white)
                    .padding(.top, 10)
                    .padding(.bottom, 10)
                
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 15) {
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 15), count: 2), spacing: 15) {
                            ForEach(EggType.allCases.filter { $0.isAvailableInShop }, id: \.rawValue) { eggType in
                                ShopItem(
                                    eggType: eggType,
                                    price: eggType.shopPrice,
                                    availableCoins: shopManager.coins,
                                    isPurchased: shopManager.isEggPurchased(eggType),
                                    action: {
                                        shopManager.purchaseEgg(eggType)
                                    }, cardSize: cardSize
                                )
                            }
                        }
                        .padding(.horizontal, 10)
                        .padding(.bottom, 20)
                    }
                    .padding()
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 26)
        .padding(.vertical, 30)
    }
}

#Preview {
    ShopView()
}

#Preview {
    ShopItem(eggType: .egg1, price: 50, availableCoins: 100, isPurchased: true, action: {}, cardSize: CGSize(width: 160, height: 180))
}

