//
//  ContentView.swift
//  Together
//
//  Created by Aida on 31.01.2026.
//

import SwiftUI

struct ContentView: View {
    
    init() {
        UITabBar.appearance().tintColor = UIColor.systemGreen
    }
    
    var body: some View {
        TabView {

            NavigationStack {
                HomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Басты бет")
            }

            EventsView()
                .tabItem {
                    Image(systemName: "calendar")
                    Text("Іс-шаралар")
                }

            ChatsView()
                .tabItem {
                    Image(systemName: "bubble.left.and.bubble.right.fill")
                    Text("Чаттар")
                }

            ProfileView()
                .tabItem {
                    Image(systemName: "person.crop.circle.fill")
                    Text("Профиль")
                }
        }

    }
}

#Preview {
    ContentView()
}
