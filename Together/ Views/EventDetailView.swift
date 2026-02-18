//
//  EventDetailView.swift
//  Together
//
//  Created by Aida on 31.01.2026.
//

import SwiftUI

struct EventDetailView: View {
    
    @State private var showCompanions = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // MARK: - Event image
                Image("event1")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 260)
                    .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                    .padding(.horizontal)
                    .padding(.top)
                
                // MARK: - Title
                Text("Аңдар Шахары 2")
                    .font(.system(size: 26, weight: .bold))
                    .padding(.horizontal)
                
                // MARK: - Date & Location
                VStack(alignment: .leading, spacing: 8) {

                    HStack(spacing: 8) {
                        Image(systemName: "clock")
                        Text("15 қаңтар")
                    }

                    HStack(spacing: 8) {
                        Image(systemName: "location")
                        Text("Chaplin MEGA Silk Way")
                    }
                }
                .font(.system(size: 15))
                .foregroundColor(.gray)
                .padding(.horizontal)
                
                // MARK: - Action button
                Button {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
                        showCompanions.toggle()
                    }
                } label: {
                    Text(showCompanions ? "Жою" : "Компания іздеймін")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: showCompanions
                                ? [
                                    Color(red: 0.85, green: 0.35, blue: 0.30),
                                    Color(red: 0.75, green: 0.25, blue: 0.22)
                                  ]
                                : [
                                    Color(red: 0.18, green: 0.65, blue: 0.45),
                                    Color(red: 0.10, green: 0.55, blue: 0.38)
                                  ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .padding(.horizontal)
                .padding(.top, 4)
                
                // MARK: - Section title
                if showCompanions {

                    Text("Сондай-ақ компания іздейді")
                        .font(.system(size: 18, weight: .semibold))
                        .padding(.horizontal)
                        .padding(.top, 8)
                        .transition(.opacity.combined(with: .move(edge: .top)))

                    VStack(spacing: 12) {

                        CompanionRow(
                            image: "person1",
                            name: "Данияр, 22",
                            interest: "кино, саяхат"
                        )

                        CompanionRow(
                            image: "person2",
                            name: "Айгүл, 20",
                            interest: "анимация, өнер"
                        )

                        CompanionRow(
                            image: "person3",
                            name: "Мадияр, 19",
                            interest: "фильмдер, музыка"
                        )
                    }
                    .padding(.horizontal)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
                Spacer(minLength: 40)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Companion Row
struct CompanionRow: View {
    
    let image: String
    let name: String
    let interest: String
    
    var body: some View {
        HStack(spacing: 12) {
            
            Image(image)
                .resizable()
                .scaledToFill()
                .frame(width: 48, height: 48)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.system(size: 16, weight: .medium))
                
                Text("Қызығушылықтары: \(interest)")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        EventDetailView()
    }
}
