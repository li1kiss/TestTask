//
//  ProfileView.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 26/10/2025.
//

import SwiftUI

struct ProfileView: View {
    
    @StateObject private var profileManager = ProfileManager()
    @FocusState private var focusedField: Field?
    
    enum Field {
        case username
        case email
    }
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Image("loadingBackground")
                .resizable()
                .ignoresSafeArea()
            GeometryReader { geometry in
                let screenWidth = geometry.size.width
                let saveButtonSize = min(screenWidth * 0.5, 250)
                
                VStack {
                    header
                    Spacer()
                    profileInfo
                    Spacer()
                    Button {
                        profileManager.saveAll()
                    } label: {
                        Image("save")
                            .resizable()
                            .scaledToFit()
                            .frame(width: saveButtonSize)
                    }
                    .padding()
                }
            }
        }
        .defaultButtonStyle()
        .navigationBarBackButtonHidden(true)
    }
    
    private var header: some View {
        HStack {
            BackButton(action: { dismiss() })
            Spacer()
        }
        .padding(.horizontal, 26)
        .padding(.top, 10)
    }
    
    private var profileInfo: some View {
        ZStack {
            VStack(spacing: 20){
                Text("Profile")
                    .textCase(.uppercase)
                    .font(Font.custom("RubikMonoOne-Regular", size: 35))
                    .foregroundStyle(Color(hex: "#FFFFFF"))
                
                profileImage
                
                TextFieldView(placeholder: $profileManager.username, text: "username", focusedField: $focusedField, fieldType: .username, onCommit: profileManager.saveUsername)
                TextFieldView(placeholder: $profileManager.email, text: "Email", focusedField: $focusedField, fieldType: .email, onCommit: profileManager.saveEmail)
            }
            .frame(maxHeight: 500)
            .background{
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(Color(hex: "#7A025A").opacity(0.8))
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(Color(hex: "#FF6CD8"), lineWidth: 3)
            }
        }
        .padding(.horizontal, 26)
        .padding(.vertical, 5)
    }
    
    private var profileImage: some View {
        GeometryReader { geometry in
            let screenWidth = geometry.size.width
            let avatarSize = min(screenWidth * 0.15, 60)
            let backgroundSize = min(screenWidth * 0.43, 170)
            let editIconSize = min(screenWidth * 0.05, 20)
            HStack{
                Spacer()
                ZStack {
                    Image("profileBackground")
                        .resizable()
                        .scaledToFit()
                        .frame(width: backgroundSize)
                        .overlay {
                            Image(profileManager.currentAvatar)
                                .resizable()
                                .scaledToFit()
                                .frame(width: avatarSize)
                        }
                        .overlay(alignment: .bottom) {
                            Button {
                                profileManager.switchAvatar()
                            } label: {
                                Image("edit")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: editIconSize)
                                    .padding(6)
                                    .background {
                                        RoundedRectangle(cornerRadius: 7)
                                            .fill(Color(hex: "#43B805"))
                                    }
                            }
                            .offset(y: 5)
                        }
                }
                .frame(width: backgroundSize, height: backgroundSize)
                Spacer()
            }
        }
        .frame(height: min(UIScreen.main.bounds.width * 0.43, 170))
    }
}

struct TextFieldView : View {
    @Binding var placeholder: String
    var text: String
    @FocusState.Binding var focusedField: ProfileView.Field?
    var fieldType: ProfileView.Field
    var onCommit: (() -> Void)?
    
    var body: some View {
        RoundedRectangle(cornerRadius: 10, style: .continuous)
            .fill(Color(hex: "#FF6CD8"))
            .frame(height: 50)
            .overlay {
                HStack {
                    TextField("", text: $placeholder, prompt: Text(text.uppercased()).foregroundColor(.white.opacity(0.7)))
                        .font(Font.custom("RubikMonoOne-Regular", size: 19))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .focused($focusedField, equals: fieldType)
                        .onChange(of: placeholder) { newValue in
                            onCommit?()
                        }
                    
                    Spacer()
                    
                    Button {
                        focusedField = fieldType
                    } label: {
                        Image("edit")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 17)
                    }
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
            }
            .padding(.horizontal, 40)
    }
}

#Preview {
    ProfileView()
}

//#Preview {
//    TextFieldView(placeholder: .constant(""), text: "eqwtr")
//}

