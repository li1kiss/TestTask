//
//  TermsOfUseView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct TermsOfUseView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ZStack {
            Image("loadingBackground")
                .resizable()
                .ignoresSafeArea()
            VStack{
                header
                Spacer()
                termsOfUse
                Spacer()
            }
            .padding(.horizontal, 26)
            .padding(.bottom, 26)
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
    
    private var termsOfUse: some View {
        ScrollView{
        VStack(spacing: 20) {
            Text("Terms of\nUse")
                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .foregroundStyle(.white)
                .padding(.top, 20)
            
            VStack(alignment: .leading, spacing: 16) {
                termsSection(
                    title: "Acceptance",
                    content: "By using this app, you agree to these terms. If you don't agree, please don't use the app."
                )
                
                termsSection(
                    title: "Usage",
                    content: "This game is for personal entertainment only. Don't use the app for any illegal or harmful purposes."
                )
                
                termsSection(
                    title: "Changes",
                    content: "We may update these terms at any time. Continued use of the app means you accept the new terms."
                )
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
    }
        .background{
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: "#7A025A").opacity(0.8))
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)
        }
        .padding(.vertical)
    }
    
    private func termsSection(title: String, content: String) -> some View {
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
    TermsOfUseView()
}
