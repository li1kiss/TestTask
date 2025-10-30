//
//  ShopManager.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 29/10/2025.
//

import Foundation
import Combine
import SwiftUI

class ShopManager: ObservableObject {
    @Published var coins: Int = 0
    
    private let userDefaults = UserDefaults.standard
    private let coinsKey = "coins"
    private let purchasedEggsKey = "purchasedEggs"
    
    init() {
        loadCoins()
    }
    
    func loadCoins() {
        if userDefaults.object(forKey: coinsKey) == nil {
            coins = 1000
            saveCoins()
        } else {
            coins = userDefaults.integer(forKey: coinsKey)
        }
    }
    
    private func saveCoins() {
        userDefaults.set(coins, forKey: coinsKey)
    }
    
    func isEggPurchased(_ eggType: EggType) -> Bool {
        let purchasedEggs = userDefaults.array(forKey: purchasedEggsKey) as? [Int] ?? []
        return purchasedEggs.contains(eggType.rawValue)
    }
    
    func markEggAsPurchased(_ eggType: EggType) {
        var purchasedEggs = userDefaults.array(forKey: purchasedEggsKey) as? [Int] ?? []
        if !purchasedEggs.contains(eggType.rawValue) {
            purchasedEggs.append(eggType.rawValue)
            userDefaults.set(purchasedEggs, forKey: purchasedEggsKey)
        }
    }
    
    func purchaseEgg(_ eggType: EggType) -> Bool {
        let price = eggType.shopPrice
        guard coins >= price && !isEggPurchased(eggType) else { return false }
        
        coins -= price
        saveCoins()
        markEggAsPurchased(eggType)
        return true
    }
}

