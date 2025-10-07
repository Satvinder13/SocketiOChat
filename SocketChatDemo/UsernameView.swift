//
//  UsernameView.swift
//  SocketChatDemo
//


import SwiftUI

struct UsernameView: View {
    @State private var username = ""
    @AppStorage("username") var storedUsername = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Enter your username")
                .font(.title)
            
            TextField("Username", text: $username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Button("Start Chat") {
                storedUsername = username
                ChatManager.shared.username = username
            }
            .disabled(username.isEmpty)
            .padding()
            .background(username.isEmpty ? Color.gray : Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
        .padding()
    }
}
