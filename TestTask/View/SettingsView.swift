//
//  Settings.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 27/10/2025.
//

import SwiftUI

struct SettingsView: View {
    
    @StateObject private var settingsManager = SettingsManager()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Image("loadingBackground")
                .resizable()
                .ignoresSafeArea()
            header
            VStack{
                profileInfo
            }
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
            .padding(.horizontal, 26)
            .padding(.top, 10)
            Spacer()
            
            Button{
                settingsManager.saveAllSettings()
            }label: {
                Image("save")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250)
                    .padding(.bottom, 40)
            }
            
        }
    }
            
    private var profileInfo: some View {
        VStack(spacing: 30){
           
            Text("Settings")
                .font(Font.custom("RubikMonoOne-Regular", size: 30))
                .foregroundStyle(.white)
                .padding(.bottom, 15)
            
            ToggleView(isOn: $settingsManager.sound, titleKey: "Sound")
            
            ToggleView(isOn: $settingsManager.notification, titleKey: "notification")
            
            ToggleView(isOn: $settingsManager.vibration, titleKey: "vibration")
             
        }
        .padding(.top,15)
        .padding(.bottom,80)
        
        .background{
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: "#7A025A").opacity(0.8))
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)
        }
        .padding(8)
    }
}

struct ToggleView: View {
    
    @Binding var isOn: Bool
    let titleKey: String
    
    var body: some View {
        HStack{
            Text(titleKey)
                .font(Font.custom("RubikMonoOne-Regular", size: 22))
                .foregroundStyle(.white)
            Spacer()
            Button(action: {
                isOn.toggle()
            }) {
                Image(isOn ? "toggleOn" : "toggleOff")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45)
            }
        }
        .padding(.horizontal, 40)
    }
}

#Preview {
    SettingsView()
}

#Preview {
    ToggleView(isOn: .constant(false), titleKey: "Test")
}
