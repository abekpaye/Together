import SwiftUI

struct HomeView: View {
    
    @State private var selectedCity: String = "Астана"
    let cities = ["Астана", "Алматы", "Шымкент", "Қарағанды"]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // MARK: - Header
                ZStack {
                    
                    HStack {
                        Text("Бірге")
                            .font(.system(size: 30, weight: .bold))
                        
                        Spacer()
                        
                        Menu {
                            ForEach(cities, id: \.self) { city in
                                Button(city) {
                                    selectedCity = city
                                }
                            }
                        } label: {
                            HStack {
                                Image(systemName: "location.fill")
                                Text(selectedCity)
                                Image(systemName: "chevron.down")
                            }
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                Color.white.opacity(0.85)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(height: 80)
                
                // MARK: - Slider
                TabView {
                    ForEach(1...3, id: \.self) { index in
                        Image("slider\(index)") // slider1, slider2, slider3
                            .resizable()
                            .scaledToFill()
                            .cornerRadius(20)
                            .padding(.horizontal)
                    }
                }
                .frame(height: 180)
                .tabViewStyle(PageTabViewStyle())
                
                // MARK: - Recommendations title
                Text("Ұсыныстар")
                    .font(.system(size: 20, weight: .semibold))
                    .padding(.horizontal)
                
                // MARK: - Recommended events
                VStack(spacing: 16) {
                    NavigationLink {
                        EventDetailView()
                    } label: {
                        EventCard(
                            imageName: "event1",
                            title: "Аңдар Шахары 2",
                            date: "15 қаңтар"
                        )
                    }
                    .buttonStyle(.plain)

                    EventCard(
                        imageName: "event2",
                        title: "Қарат Нұртастың концерті",
                        date: "18 ақпан"
                    )
                    
                    EventCard(
                        imageName: "event3",
                        title: "Жаппай коньки тебу",
                        date: "18 қаңтар"
                    )
                }
                .padding(.horizontal)
            }
            .padding(.top)
        }
    }
}

// MARK: - Event Card
struct EventCard: View {
    
    let imageName: String
    let title: String
    let date: String
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .cornerRadius(20)
                .overlay(
                    LinearGradient(
                        gradient: Gradient(colors: [.clear, .black.opacity(0.6)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(date)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding()
        }
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
