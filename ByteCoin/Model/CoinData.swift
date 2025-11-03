//
//  CoinData.swift
//  ByteCoin
//
//  Created by Mohammed on 28/08/2025.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

struct CoinData: Decodable {
    let data: Data1
}

struct Data1: Decodable {
    let BTC: BTC
}

struct BTC: Decodable {
    let quote: [String: Currency]   // <-- dictionary instead of fixed "USD"
}

struct Currency: Decodable {
    let price: Double
}
