//
//  CoinsManager.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 29/10/2025.
//

import Foundation
import Combine

class CoinsManager: ObservableObject {
    @Published var coins: Int = 0
    
    private let userDefaults = UserDefaults.standard
    private let coinsKey = "coins"
    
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
    
    func saveCoins() {
        userDefaults.set(coins, forKey: coinsKey)
    }
    
    func refreshCoins() {
        loadCoins()
    }
}

