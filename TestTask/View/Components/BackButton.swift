//
//  BackButton.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 29/10/2025.
//

import SwiftUI

struct BackButton: View {
    let action: () -> Void
    
    private var buttonSize: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return min(screenWidth * 0.17, 80)
    }
    
    var body: some View {
        Button(action: action) {
            Image("back")
                .resizable()
                .scaledToFit()
                .frame(width: buttonSize)
        }
    }
}

#Preview {
    BackButton(action: {})
}

