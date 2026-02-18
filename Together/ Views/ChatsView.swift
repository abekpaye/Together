//
//  ChatsView.swift
//  Together
//
//  Created by Aida on 31.01.2026.
//

import SwiftUI

struct ChatsView: View {
    
    let chats: [ChatItem] = [
        ChatItem(name: "Айдана", lastMessage: "Бүгін концертке барамыз ба?", image: "user1"),
        ChatItem(name: "Cinema Lovers 🎬", lastMessage: "Фильм 19:30-да басталады", image: "group1"),
        ChatItem(name: "Нұрлан", lastMessage: "Жақсы, кездестік 👍", image: "user2"),
        ChatItem(name: "Тауда серуен ⛰️", lastMessage: "Ертең ауа райы керемет!", image: "group2"),
        ChatItem(name: "Әсем", lastMessage: "Қай жерде кездесеміз?", image: "user3")
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                
                // MARK: - Search imitation
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    Text("Чатты іздеу")
                        .foregroundColor(.gray)
                    Spacer()
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(16)
                .padding(.horizontal)
                .padding(.top)
                
                // MARK: - Chats list
                VStack(spacing: 12) {
                    ForEach(chats) { chat in
                        ChatRow(chat: chat)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

// MARK: - Chat Row
struct ChatRow: View {
    
    let chat: ChatItem
    
    var body: some View {
        HStack(spacing: 12) {
            
            Image(chat.image)
                .resizable()
                .scaledToFill()
                .frame(width: 48, height: 48)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(chat.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                
                Text(chat.lastMessage)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .lineLimit(1)
            }
            
            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

// MARK: - Model
struct ChatItem: Identifiable {
    let id = UUID()
    let name: String
    let lastMessage: String
    let image: String
}

#Preview {
    ChatsView()
}
