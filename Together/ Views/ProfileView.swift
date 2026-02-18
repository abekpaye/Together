//
//  ProfileView.swift
//  Together
//
//  Created by Aida on 31.01.2026.
//

import SwiftUI

struct ProfileView: View {
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // MARK: - Avatar
                Image("profile_avatar")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(
                                LinearGradient(
                                    colors: [.green, .mint],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 3
                            )
                    )
                    .padding(.top)
                
                // MARK: - Name
                Text("Айгерім С.")
                    .font(.system(size: 22, weight: .semibold))
                
                // MARK: - About
                Text("Жаңа адамдармен танысқанды ұнатамын. Кино мен концерттерге жиі барамын. Ортақ қызығушылықтары бар жақсы серіктес іздеймін.")
                    .font(.system(size: 16))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.leading)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .padding(.horizontal)

                
                // MARK: - Info cards
                VStack(spacing: 12) {
                    
                    ProfileInfoRow(
                        title: "Жасы",
                        value: "21"
                    )
                    
                    ProfileInfoRow(
                        title: "Статус",
                        value: "Бойдақ"
                    )
                    
                    ProfileInfoRow(
                        title: "Қызығушылықтар",
                        value: "Кино, музыка, саяхат, спорт"
                    )
                }
                .padding(.horizontal)
                
                Spacer(minLength: 40)
            }
        }
    }
}

// MARK: - Info Row
struct ProfileInfoRow: View {
    
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 15))
                .foregroundColor(.gray)
            
            Spacer()
            
            Text(value)
                .font(.system(size: 15, weight: .medium))
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    ProfileView()
}
