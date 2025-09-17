//
//  CountryModel.swift
//  Dandy
//
//  Created by Obaro Moses on 16/09/2025.
//

import UIKit

struct Country: Codable {
    let id: Int
    let name: String
    let isoAlpha2: String
    let isoAlpha3: String
    let isoNumeric: Int
    let currency: Currency
    let flag: String
    
    var flagImage: UIImage? {
        guard let data = Data(base64Encoded: flag) else { return nil }
        return UIImage(data: data)
    }
}

struct Currency: Codable {
    let code: String
    let name: String
    let symbol: String
}
