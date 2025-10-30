//
//  EggModel.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

enum EggType: Int, CaseIterable {
    case egg1 = 1
    case egg2 = 2
    case egg3 = 3
    case egg4 = 4
    case egg5 = 5
    case egg6 = 6
    case egg7 = 7
    case egg8 = 8
    case egg9 = 9
    case egg10 = 10
    case egg11 = 11
    
    var assetName: String {
        return "egg\(self.rawValue)"
    }
    
    var displayName: String {
        switch self {
        case .egg1: return "Lime Egg"
        case .egg2: return "Golden Egg"
        case .egg3: return "Amethyst Egg"
        case .egg4: return "Striped Egg"
        case .egg5: return "Raspberry Egg"
        case .egg6: return "Dark Striped Egg"
        case .egg7: return "Pink Star Egg"
        case .egg8: return "Blue Star Egg"
        case .egg9: return "Dragon Egg"
        case .egg10: return "Lava Egg"
        case .egg11: return "Legendary Dragon Egg"
        }
    }
    
    var scoreValue: Int {

        switch self {
        case .egg1: return 10
        case .egg2: return 15
        case .egg3: return 20
        case .egg4: return 25
        case .egg5: return 30
        case .egg6: return 40
        case .egg7: return 50
        case .egg8: return 60
        case .egg9: return 75
        case .egg10: return 100
        case .egg11: return 200
        }
    }
    
    var goldValue: Int {
    
        switch self {
        case .egg2: return 1
        default: return 0
        }
    }
    
    static func random() -> EggType {
        return EggType(rawValue: Int.random(in: 1...11)) ?? .egg1
    }
}

struct Egg {
    let id = UUID()
    var position: CGPoint
    var createdAt: Date
    var type: EggType
    var rotation: Double
    
    var scoreValue: Int {
        return type.scoreValue
    }
    
    var goldValue: Int {
        return type.goldValue
    }
    
    var assetName: String {
        return type.assetName
    }
    
    var displayName: String {
        return type.displayName
    }
}

