import SwiftUI

// Model for each site
struct Place: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let description: String
    let mapURL: String
}

struct HomeView: View {
    
    let places: [Place] = [
        Place(
            name: "Ancient City of Anuradhapura",
            imageName: "Anuradhapura",
            description: "The Ancient City of Anuradhapura was the first capital of Sri Lanka and one of the oldest continuously inhabited cities in the world. Established in the 4th century BCE, it is renowned for its massive stupas, sacred Bodhi Tree, and sophisticated irrigation systems that supported large populations. The city played a central role in the spread and development of Buddhism in Sri Lanka and remains an important pilgrimage site today.",
            mapURL: "https://www.google.com/maps/search/?api=1&query=Ancient+City+of+Anuradhapura+Sri+Lanka"
        ),
        Place(
            name: "Ancient City of Polonnaruwa",
            imageName: "Polonnaruwa",
            description: "Polonnaruwa served as Sri Lanka’s medieval capital from the 11th to 13th centuries and represents the peak of ancient Sinhalese architecture and sculpture. The city is famous for its well-preserved palaces, temples, and stone carvings, including the Gal Vihara rock statues of the Buddha. Its advanced water management systems highlight the engineering skills of the period.",
            mapURL: "https://www.google.com/maps/search/?api=1&query=Ancient+City+of+Polonnaruwa+Sri+Lanka"
        ),
        Place(
            name: "Ancient City of Sigiriya",
            imageName: "Sigiriya",
            description: "Sigiriya is a remarkable 5th-century rock fortress built atop a massive granite outcrop by King Kashyapa. The site is celebrated for its unique urban planning, landscaped gardens, colorful frescoes of celestial maidens, and the Mirror Wall with ancient inscriptions. Sigiriya stands as an outstanding example of early town planning and artistic achievement.",
            mapURL: "https://www.google.com/maps/search/?api=1&query=Sigiriya+Rock+Fortress+Sri+Lanka"
        ),
        Place(
            name: "Sacred City of Kandy",
            imageName: "CityOfKandy",
            description:"The Sacred City of Kandy was the last royal capital of Sri Lanka and remains a major religious and cultural center. It is home to the Temple of the Sacred Tooth Relic, which houses a tooth of the Buddha and holds immense spiritual significance for Buddhists. The city is also known for its traditional Kandyan architecture and annual Esala Perahera festival.",
            mapURL: "https://www.google.com/maps/search/?api=1&query=Sri+Dalada+Maligawa+Kandy+Sri+Lanka"

        ),
        Place(
            name: "Old Town of Galle and its Fortifications",
            imageName: "GalleFort",
            description: "The Old Town of Galle and its Fortifications represent a well-preserved example of a European-built fortified city in South and Southeast Asia. Developed initially by the Portuguese and later expanded by the Dutch, the fort reflects a fusion of European architectural styles with local traditions. Today, it stands as a living heritage site with historic buildings, streets, and ramparts.",
            mapURL: "https://www.google.com/maps/search/?api=1&query=Galle+Fort+Sri+Lanka"

        ),
        Place(
            name: "Sinharaja Forest Reserve",
            imageName: "SinharajaForestReserve",
            description: "The Sinharaja Forest Reserve is Sri Lanka’s most important tropical rainforest and a global biodiversity hotspot. It is home to a high number of endemic plant and animal species, including rare birds, mammals, and reptiles. As a protected natural site, Sinharaja plays a vital role in conservation, climate regulation, and ecological research.",
          mapURL: "https://www.google.com/maps/search/?api=1&query=Sinharaja+Forest+Reserve+Sri+Lanka"

        )
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                // 🔹 Background
                
                LinearGradient(
                    colors: [
                        Color.blue.opacity(0.14),
                        Color.green.opacity(0.012),
                        Color.white
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack(spacing: 12) {
                    
                    // 🔹 Header
                    VStack(spacing: 6) {
                        Text("UNESCO")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                        
                        Text("World Heritage Sites of Sri Lanka 🇱🇰")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top)
                    
                    // 🔹 List
                    List(places) { place in
                        NavigationLink {
                            ContentView(place: place)
                        } label: {
                            
                            HStack(spacing: 16) {
                                Image(place.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 56, height: 56)
                                    .cornerRadius(10)
                                
                                Text(place.name)
                                    .font(.headline)
                            }
                            .padding(10)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(.ultraThinMaterial)
                            )
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground( LinearGradient(
                            colors: [
                                Color.blue.opacity(0.08),
                                Color.green.opacity(0.08),
                                Color.white
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
                .padding(.horizontal)
            }
            .safeAreaInset(edge: .bottom) {
                VStack(spacing: 6) {
                    Divider()
                        .opacity(0.2)
                    
                    Text("6 UNESCO World Heritage Sites")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(.ultraThinMaterial)
            }
        }
    }
}
#Preview {
    HomeView()
}
