//
//  Untitled.swift
//  HarryPotterBooks
//
//  Created by Anderson Rodrigues on 18/08/25.
//

import Foundation

enum APIEndpoint {
    case books(Int?, Int?, Int?, String?)
    case randomBooks
    case characters(Int?, Int?, Int?, String?)
    case randomCharacters
    case houses(Int?, Int?, Int?, String?)
    case randomHouses
    case spells(Int?, Int?, Int?, String?)
    case randomSpells
}

extension APIEndpoint {
    var path: String {
        var path: String
        
        switch self {
        case .books: path = "/books"
        case .randomBooks: path = "/books/random"
        case .characters: path = "/characters"
        case .randomCharacters: path = "/characters/random"
        case .houses: path = "/houses"
        case .randomHouses: path = "/houses/random"
        case .spells: path = "/spells"
        case .randomSpells: path = "/spells/random"
        }
        
        return path
    }
    
    var parameters: [String: Any] {
        var parameters: [String: Any] = [:]
        
        switch self {
        case let .books(index, max, page, search),
             let .characters(index, max, page, search),
             let .houses(index, max, page, search),
             let .spells(index, max, page, search):
            parameters.append(["index": index])
            parameters.append(["max": max])
            parameters.append(["page": page])
            parameters.append(["search": search])
        case .randomBooks,
             .randomCharacters,
             .randomHouses,
             .randomSpells:
            break
        }
        
        return parameters
    }
}

extension Dictionary {
    mutating func append(_ newValue: [Key: Value?]) {
        for (k, v) in newValue {
            guard let v else { continue }
            self[k] = v
        }
    }
}
