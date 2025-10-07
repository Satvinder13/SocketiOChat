//
//  SocketManager.swift
//

import SocketIO
import Foundation


class ChatManager: ObservableObject {
    static let shared = ChatManager()
    
    private var manager: SocketManager
    private var socket: SocketIOClient
    
    @Published var messages: [ChatMessage] = []
    var username: String = ""
    
    private init() {
        manager = SocketManager(
            socketURL: URL(string: "http://192.168.18.167:5050")!,
            config: [.log(true), .compress, .forceWebsockets(true)]
        )
        socket = manager.defaultSocket
        
        setupSocketEvents()
        socket.connect()
    }
    
    private func setupSocketEvents() {
        socket.on(clientEvent: .connect) { data, ack in
            print("✅ Connected to server")
        }
        
        socket.on("chatMessage") { [weak self] data, ack in
            guard let self = self else { return }
            
            if let dict = data[0] as? [String: Any],
               let username = dict["username"] as? String,
               let message = dict["message"] as? String,
               let timestampString = dict["timestamp"] as? String,
               let timestamp = Date.fromISO(timestampString) {
                
                let chatMessage = ChatMessage(
                    username: username,
                    message: message,
                    timestamp: timestamp
                )
                
                DispatchQueue.main.async {
                    self.messages.append(chatMessage)
                }
            }
        }
    }
    
    func sendMessage(_ message: String) {
        guard !username.isEmpty else { return }
        
        let timestamp = Date()
        let payload: [String: Any] = [
            "username": username,
            "message": message
        ]
        socket.emit("chatMessage", payload)
    }
}
