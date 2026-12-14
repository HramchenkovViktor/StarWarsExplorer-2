//
//  NetworkService.swift
//  StarWarsExplorer№2
//
//  Created by Виктор on 14.12.2026.
//

import Foundation

class NetworkService {
    
    func fetchCharacters() async throws -> [StarWarsCharacter] {
        let url = URL(string: "https://swapi.dev/api/people/")
        
        guard let validUrl = url else {
            throw URLError(.badURL)
        }
        let (data, response) =  try await URLSession.shared.data(from: validUrl)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        let characterResponse = try decoder.decode(CharactersResponse.self, from: data)
        
        return characterResponse.results
    }
}
