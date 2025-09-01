import SwiftUI

struct PokemonDetailView: View {
    @StateObject private var vm: PokemonDetailViewModel
    @EnvironmentObject private var favorites: FavoritesStore
    init(idOrName: String) { _vm = StateObject(wrappedValue: PokemonDetailViewModel(idOrName: idOrName)) }

    var body: some View {
        content
            .navigationTitle(titleText)
            .navigationBarTitleDisplayMode(.inline)
            .onAppear { if case .idle = vm.state { vm.load() } }
    }

    private var titleText: String {
        if case .loaded(let d) = vm.state { return "\(d.name.capitalized) #\(d.id)" }
        return "Loading…"
    }

    @ViewBuilder
    private var content: some View {
        switch vm.state {
        case .idle, .loading:
            VStack { Spacer(); ProgressView(); Spacer() }

        case .failed(let msg):
            VStack(spacing: 12) {
                Text(msg).foregroundStyle(.red)
                Button("Tekrar Dene") { vm.retry() }
            }.frame(maxWidth: .infinity, maxHeight: .infinity)

        case .loaded(let d):
            ScrollView {
                VStack(spacing: 16) {
                    AsyncImage(url: d.officialArtworkURL) { phase in
                        switch phase {
                        case .empty:  ProgressView().frame(height: 200)
                        case .success(let img):
                            img.resizable().scaledToFit().frame(maxWidth: 320)
                        case .failure:
                            // Ek güvence: fallback zaten verildi ama yine de ikon göster
                            Image(systemName: "photo").resizable().scaledToFit().frame(height: 200)
                        @unknown default: EmptyView()
                        }
                    }


                    // Basic stats
                    VStack(alignment: .leading, spacing: 10) {
                        ForEach(d.stats, id: \.stat.name) { s in
                            VStack(alignment: .leading) {
                                HStack {
                                    Text(s.stat.name.uppercased()).font(.caption).bold()
                                    Spacer(); Text("\(s.baseStat)")
                                }
                                ProgressView(value: min(Double(s.baseStat), 200), total: 200)
                            }
                        }
                    }
                }
                .padding()
            }
            
            Button {
                favorites.toggle(id: d.id)
            } label: {
                Label(favorites.isFavorite(id: d.id) ? "Favorilerden Çıkar" : "Favorilere Ekle",
                      systemImage: favorites.isFavorite(id: d.id) ? "star.fill" : "star")
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
