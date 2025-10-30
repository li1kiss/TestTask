//
//  PrivcyPolicyView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct PrivcyPolicyView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ZStack {
            Image("loadingBackground")
                .resizable()
                .ignoresSafeArea()
            VStack{
                header
                Spacer()
                privacyPolicy
                Spacer()
            }
            .padding(.horizontal, 26)
        }
        .defaultButtonStyle()
        .navigationBarBackButtonHidden(true)
    }
    
    private var header: some View {
        VStack{
            HStack {
                BackButton(action: { dismiss() })
                Spacer()
            }
            .padding(.top, 10)
            
        }
    }
    
    private var privacyPolicy: some View {
        VStack(spacing: 20) {
            Text("Privacy\nPolicy")
                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
                .foregroundStyle(.white)
                .padding(.top, 20)
                        
                        VStack(alignment: .leading, spacing: 16) {
                            policySection(
                                title: "Privacy",
                                content: "All game data (scores, coins, profile) is stored locally on your device only. We don't collect or share any personal information."
                            )
                            
                            policySection(
                                title: "Data",
                                content: "Your data stays on your device and never leaves it. Uninstall the app to delete all data."
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 30)
                    }
        .background{
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: "#7A025A").opacity(0.8))
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)
        }
        .padding(.vertical)
    }
    
    private func policySection(title: String, content: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(Font.custom("RubikMonoOne-Regular", size: 18))
                .foregroundStyle(Color(hex: "#FFE500"))
            
            Text(content)
                .font(Font.custom("RubikMonoOne-Regular", size: 14))
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical, 8)
    }
    
}

#Preview {
    PrivcyPolicyView()
}
