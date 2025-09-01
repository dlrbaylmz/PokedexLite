import Foundation

struct PokemonDetail: Codable, Identifiable {
    struct PokemonTypeEntry: Codable {
        struct TypeName: Codable { let name: String }
        let slot: Int
        let type: TypeName
    }
    struct StatEntry: Codable {
        struct StatName: Codable { let name: String }
        let baseStat: Int
        let effort: Int
        let stat: StatName
    }
    struct Sprites: Codable {
        struct Other: Codable {
            struct Official: Codable {
                let frontDefault: String?
                enum CodingKeys: String, CodingKey { case frontDefault = "front_default" }
            }
            let officialArtwork: Official?
            enum CodingKeys: String, CodingKey { case officialArtwork = "official-artwork" }
        }
        let other: Other?
    }

    let id: Int
    let name: String
    let types: [PokemonTypeEntry]
    let stats: [StatEntry]
    let sprites: Sprites

    var officialArtworkURL: URL? {
        if let s = sprites.other?.officialArtwork?.frontDefault,
           let url = URL(string: s) {
            return url
        }
    
        return URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(id).png")
    
    }
}
