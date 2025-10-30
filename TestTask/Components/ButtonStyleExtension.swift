//
//  ButtonStyleExtension.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct PressScaleStyle: ButtonStyle {
    var scale: CGFloat = 0.94
    var animation: Animation = .interpolatingSpring(stiffness: 400, damping: 12)

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1)
            .animation(animation, value: configuration.isPressed)
    }
}

extension Button {
    func pressScaleStyle() -> some View {
        self.buttonStyle(PressScaleStyle())
    }
}

extension View {
    func defaultButtonStyle() -> some View {
        self.buttonStyle(PressScaleStyle())
    }
}

