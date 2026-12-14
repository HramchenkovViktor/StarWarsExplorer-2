//
//  CharacterResponse.swift
//  StarWarsExplorer№2
//
//  Created by Виктор on 14.12.2026.
//

import Foundation

struct CharactersResponse: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [StarWarsCharacter]
    
}
