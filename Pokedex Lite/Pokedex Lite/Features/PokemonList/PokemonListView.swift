import SwiftUI

struct PokemonListView: View {
    @StateObject private var vm = PokemonListViewModel()
    @EnvironmentObject private var favorites: FavoritesStore

    var body: some View {
        NavigationStack {
            VStack(spacing: 8) {
                TextField("Ada göre ara…", text: $vm.query)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)

                List {
                    ForEach(vm.filteredItems, id: \.self) { item in
                        HStack(spacing: 12) {
                            
                            NavigationLink(destination: PokemonDetailView(idOrName: String(item.id))) {
                                HStack(spacing: 12) {
                                    AsyncImage(url: item.spriteURL) { phase in
                                        switch phase {
                                        case .empty:
                                            ProgressView().frame(width: 44, height: 44)
                                        case .success(let img):
                                            img.resizable().scaledToFit().frame(width: 44, height: 44)
                                        case .failure:
                                            Image(systemName: "photo").frame(width: 44, height: 44)
                                        @unknown default:
                                            EmptyView()
                                        }
                                    }
                                    Text(item.name.capitalized).font(.headline)
                                    if item.id > 0 {
                                        Text("#\(item.id)").foregroundStyle(.secondary)
                                    }
                                }
                            }
                            .buttonStyle(.plain)

                            Spacer()

                    
                            Button {
                                favorites.toggle(id: item.id)
                            } label: {
                                Image(systemName: favorites.isFavorite(id: item.id) ? "star.fill" : "star")
                                    .foregroundColor(.yellow)
                            }
                            .buttonStyle(.borderless) 
                        }
                        .padding(.vertical, 4)
                        .onAppear {
                            if item == vm.items.last {
                                Task { await vm.loadMore() }
                            }
                        }
                    }

                    if vm.isLoading {
                        HStack { Spacer(); ProgressView(); Spacer() }
                    }

                    if let msg = vm.errorMessage {
                        VStack(spacing: 8) {
                            Text(msg).foregroundStyle(.red)
                            Button("Tekrar Dene") { vm.retry() }
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("Pokedex Lite")
        }
        .task { vm.loadInitialIfNeeded() }
        .refreshable { await vm.reload() }
    }
}
