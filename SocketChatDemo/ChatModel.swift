//
//  ChatModel.swift
//  SocketChatDemo
//
//  Created by Paras Technologies on 07/10/25.
//

import Foundation

struct ChatMessage: Identifiable, Codable {
    var id = UUID()           // unique id for SwiftUI ForEach
    var username: String      // sender username
    var message: String       // message text
    var timestamp: String       // time message was sent
    
    init(username: String, message: String, timestamp:String) {
        self.username = username
        self.message = message
        self.timestamp = timestamp
    }
}

