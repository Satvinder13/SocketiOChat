//
//  socketKeys.swift
//

import Foundation

enum socketKeys : String {

    case user_id = "user_id"
    case senderID = "sender_id"
    case receiverID = "receiver_id"
    case receiverIDs = "receiver_ids"
    case message_type = "message_type"
    case message = "message"
    var instance : String {
        return self.rawValue
    }
}

enum socketEmitters:String{
    
    case SendMessage = "SendMessage"
    case GetMessages = "GetMessages"
    case RecentChat  = "RecentChat"
    case ReadMessage  = "ReadMessage"

    var instance : String {
        return self.rawValue
    }
}


enum socketListeners:String{
    
    case GetMessages = "GetMessages"
    case SendMessage = "SendMessage"
    case SendGroupMessage = "SendGroupMessage"
    case ConnectUser = "UserConnect"
    case RecentChat  = "RecentChat"
    case ReadMessage = "ReadMessage"
    case GetUnReadCount = "GetUnReadCount"
    case JoinGroup = "JoinGroup"
    case ClearChat = "ClearChat"
    case Typing = "Typing"
    case UpdateGroupMessage = "UpdateGroupMessage"
    var instance : String {
        return self.rawValue
    }
}



