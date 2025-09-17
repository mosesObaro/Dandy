//
//  Helpers.swift
//  Dandy
//
//  Created by Obaro Moses on 16/09/2025.
//

import Foundation

class JsonLoader{
    
    static func loadCountries() -> [Country] {
        guard let url = Bundle.main.url(forResource: "countries", withExtension: "json") else {
            print("Could not find countries.json")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let countries = try JSONDecoder().decode([Country].self, from: data)
            return countries
        } catch {
            print("Failed to load or decode countries.json:", error)
            return []
        }
    }
}
