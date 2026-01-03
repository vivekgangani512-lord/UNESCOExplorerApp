import SwiftUI

struct ContentView: View {
    let place: Place

    var body: some View {
        ScrollView {
            VStack {
                VStack(alignment: .leading, spacing: 20) {

                    Image(place.imageName)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(14)

                    Text(place.name)
                        .font(.title)
                        .fontWeight(.bold)

                    HStack(spacing: 6) {
                        ForEach(0..<4) { _ in
                            Image(systemName: "star.fill")
                        }
                        Image(systemName: "star.leadinghalf.filled")

                        Text("(4.5/5)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .foregroundColor(.blue)

                    Text(place.description)
                        .font(.body)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.ultraThinMaterial)
                )
                .padding()
            }
        }
        .background(
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.08),
                    Color.cyan.opacity(0.08)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        )
        .navigationTitle(place.name)
        .navigationBarTitleDisplayMode(.inline)

        // 🔹 Bottom button (correct & professional)
        .safeAreaInset(edge: .bottom) {
            if let url = URL(string: place.mapURL) {
                Link(destination: url) {
                    HStack {
                        Image(systemName: "map")
                        Text("Open in Google Maps")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
                    .padding(.horizontal)
                }
                .background(.ultraThinMaterial)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ContentView(
            place: Place(
                name: "Ancient City of Anuradhapura",
                imageName: "Anuradhapura",
                description: "The Ancient City of Anuradhapura was the first capital of Sri Lanka and one of the oldest continuously inhabited cities in the world. Established in the 4th century BCE, it is renowned for its massive stupas, sacred Bodhi Tree, and sophisticated irrigation systems that supported large populations. The city played a central role in the spread and development of Buddhism in Sri Lanka and remains an important pilgrimage site today.",
                mapURL: "https://www.google.com/maps/place/Anuradhapura,+Sri+Lanka"
            )
        )
    }
}
