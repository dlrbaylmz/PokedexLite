import XCTest
@testable import Pokedex_Lite

final class PokedexLiteTests: XCTestCase {

    func testPokemonListDecode() throws {
       
        let bundle = Bundle(for: type(of: self))
        guard let url = bundle.url(forResource: "pokemon_list_sample", withExtension: "json") else {
            XCTFail("Sample JSON not found")
            return
        }
        let data = try Data(contentsOf: url)

      
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let response = try decoder.decode(PokemonListResponse.self, from: data)

       
        XCTAssertEqual(response.results.count, 2)
        XCTAssertEqual(response.results.first?.name, "bulbasaur")
        XCTAssertEqual(response.results.first?.id, 1)
    }
}
