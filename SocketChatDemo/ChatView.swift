import SwiftUI

struct ChatView: View {
    @StateObject private var chatManager = ChatManager.shared
    @State private var newMessage = ""
    
    var body: some View {
        VStack {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ForEach(chatManager.messages) { msg in
                            HStack {
                                if msg.username == chatManager.username {
                                    Spacer()
                                    VStack(alignment: .trailing) {
                                        Text(msg.message)
                                            .padding(10)
                                            .background(Color.blue.opacity(0.7))
                                            .foregroundColor(.white)
                                            .cornerRadius(10)
                                        Text(msg.timestamp)
                                            .font(.caption2)
                                            .foregroundColor(.gray)
                                    }
                                } else {
                                    VStack(alignment: .leading) {
                                        Text(msg.username)
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                        Text(msg.message)
                                            .padding(10)
                                            .background(Color.gray.opacity(0.3))
                                            .foregroundColor(.black)
                                            .cornerRadius(10)
                                        Text(msg.timestamp )
                                            .font(.caption2)
                                            .foregroundColor(.gray)
                                    }
                                    Spacer()
                                }
                            }
                        }
                    }
                    .padding()
                }
                .onChange(of: chatManager.messages.count) { _ in
                    if let last = chatManager.messages.last {
                        proxy.scrollTo(last.id, anchor: .bottom)
                    }
                }
            }
            
            HStack {
                TextField("Enter message", text: $newMessage)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                Button(action: {
                    guard !newMessage.isEmpty else { return }
                    chatManager.sendMessage(newMessage)
                    newMessage = ""
                }) {
                    Text("Send")
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
            .padding()
        }
        .navigationBarTitle(chatManager.username, displayMode: .inline)
    }
}
