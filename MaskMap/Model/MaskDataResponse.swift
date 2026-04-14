//
//  MaskDataResponse.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/30.
//

import Foundation

struct MaskDataResponse: Decodable {
    private(set) var type: String = ""
    private(set) var features: [Features] = []

    enum CodingKeys: String, CodingKey {
        case type
        case features
    }
}

struct Features: Decodable {
    let type: String
    let properties: Properties
    let geometry: Geometry

    enum CodingKeys: String, CodingKey {
        case type
        case properties
        case geometry
    }
}

struct Properties: Decodable {
    let id: String
    let name: String
    let phone: String
    let address: String
    let maskAdult: Int
    let maskChild: Int
    let updated: String
    let available: String

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case phone
        case address
        case maskAdult = "mask_adult"
        case maskChild = "mask_child"
        case updated
        case available
    }
}

struct Geometry: Decodable {
    let type: String
    let coordinates: [Double]
    
    var longitude: Double? { coordinates.count > 0 ? coordinates[0] : nil }
    var latitude: Double? { coordinates.count > 1 ? coordinates[1] : nil }

    enum CodingKeys: String, CodingKey {
        case type
        case coordinates
    }
}
