#  Pokedex Lite

Basit bir **Pokédex uygulaması**.  
Swift + SwiftUI kullanarak [PokeAPI](https://pokeapi.co/) üzerinden Pokémon verilerini çeker.

---

##  Özellikler
- **Liste ekranı**
  - Pokémon adlarını ve küçük sprite görsellerini listeler
  - Arama kutusu ile isme göre filtreleme
  - Scroll → “Load More” (sayfalama)
  - Pull-to-refresh
  - Hata mesajı ve “Retry” butonu
  - Favori ⭐️ ekleme/çıkarma

- **Detay ekranı**
  - Pokémon adı, ID’si
  - Büyük görsel (official artwork yoksa küçük sprite)
  - Temel istatistikler (HP, Attack, Defense, Sp.Atk, Sp.Def, Speed)
  - Favorilere ekle/çıkar butonu

- **Networking**
  - `URLSession` tabanlı `NetworkClient`
  - Basit error handling (`NetworkError`)
  - Hafif caching (`URLCache`)

- **State Management**
  - `@StateObject` ve `@Published` ile `ViewModel`’ler
  - `async/await` ile veri çekme

- **Favorites**
  - `UserDefaults` ile saklanır
  - Uygulama kapatılıp açıldığında korunur

- **Testler**
  - JSON decode testleri (`XCTest`)
  - Örnek response dosyaları ile model parsing doğrulaması

---

## 📂 Proje Yapısı
Pokedex Lite
├── API
│   └── PokemonAPI.swift
├── Cache
│   └── ResponseCache.swift (ops.)
├── Features
│   ├── PokemonList
│   │   ├── PokemonListView.swift
│   │   └── PokemonListViewModel.swift
│   └── Details
│       ├── PokemonDetailView.swift
│       └── PokemonDetailViewModel.swift
├── Models
│   ├── PokemonListModels.swift
│   └── PokemonDetail.swift
├── Networking
│   └── NetworkClient.swift
├── Favorites
│   └── FavoritesStore.swift
├── Tests
│   └── pokemon_list_sample.json
└── App
├── AppDelegate.swift
└── SceneDelegate.swift

---

## Teknolojiler
- Swift 5.9+
- iOS 16+
- SwiftUI
- URLSession + async/await
- XCTest

---

##  Çalıştırma
1. `git clone` veya dosyaları indir
2. `Pokedex Lite.xcodeproj` dosyasını Xcode ile aç
3. **Simulator** veya gerçek cihazda çalıştır (`⌘R`)
4. Testleri çalıştırmak için: `⌘U`

---

##  Ekran Görüntüleri
- **Liste**: Pokémon adları + küçük sprite + arama + ⭐️
- **Detay**: Pokémon resmi + statlar + favori butonu


  <img width="391" height="803" alt="Ekran Resmi 2025-09-02 00 45 28" src="https://github.com/user-attachments/assets/e599d2f6-bcb2-46d3-9bf6-6eab9803075f" />
<img width="395" height="801" alt="Ekran Resmi 2025-09-02 00 45 35" src="https://github.com/user-attachments/assets/03910451-cffe-42da-9951-e389d22ebecf" />
<img width="396" height="795" alt="Ekran Resmi 2025-09-02 00 45 49" src="https://github.com/user-attachments/assets/0391ee38-a3e5-4efe-bfd5-0beb167a0025" />
<img width="393" height="795" alt="Ekran Resmi 2025-09-02 00 46 01" src="https://github.com/user-attachments/assets/9b53b6be-e777-495d-ba9c-40bc0ec80ede" />

  
