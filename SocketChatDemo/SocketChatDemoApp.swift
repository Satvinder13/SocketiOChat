//
//  SocketChatDemoApp.swift
//  SocketChatDemo
//
//  Created by Paras Technologies on 01/10/25.
//

import SwiftUI

@main
struct SocketChatDemoApp: App {
    @AppStorage("username") var storedUsername = ""
    
    var body: some Scene {
        WindowGroup {
            if storedUsername.isEmpty {
                UsernameView()
            } else {
                ChatView()
                    .onAppear {
                        ChatManager.shared.username = storedUsername
                    }
            }
        }
    }
}
