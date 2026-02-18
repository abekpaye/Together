//
//  EventsView.swift
//  Together
//
//  Created by Aida on 31.01.2026.
//

import SwiftUI

struct EventsView: View {
    
    let categories: [EventCategory] = [
        EventCategory(title: "Кино", image: "cat_cinema"),
        EventCategory(title: "Театр", image: "cat_theatre"),
        EventCategory(title: "Концерт", image: "cat_concert"),
        EventCategory(title: "Көрмелер", image: "cat_exhibition"),
        EventCategory(title: "Спорт", image: "cat_sport"),
        EventCategory(title: "Серуен", image: "cat_walk"),
        EventCategory(title: "Кофе & Чай", image: "cat_coffee"),
        EventCategory(title: "Тамақтану", image: "cat_food"),
        EventCategory(title: "Ойындар", image: "cat_games"),
        EventCategory(title: "Даму", image: "cat_education")
    ]
    
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // MARK: - Search imitation
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    Text("Іс-шараларды іздеу")
                        .foregroundColor(.gray)
                    Spacer()
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(16)
                .padding(.horizontal)
                .padding(.top)
                
                // MARK: - Categories grid
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(categories) { category in
                        CategoryCard(category: category)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

// MARK: - Category Card
struct CategoryCard: View {
    
    let category: EventCategory
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(category.image)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .cornerRadius(20)
                .overlay(
                    LinearGradient(
                        gradient: Gradient(colors: [.clear, .black.opacity(0.55)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            
            Text(category.title)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .padding()
        }
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

// MARK: - Model
struct EventCategory: Identifiable {
    let id = UUID()
    let title: String
    let image: String
}

#Preview {
    EventsView()
}
