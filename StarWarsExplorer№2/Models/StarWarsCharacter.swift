//
//  Models.swift
//  StarWarsExplorer№2
//
//  Created by Виктор on 14.12.2026.
//

import Foundation

struct StarWarsCharacter: Codable {
    let name: String
    let mass: String
    let height: String?
    let birthYear: String
    let url: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case mass
        case height
        case birthYear = "birth_year"
        case url
    }
}
