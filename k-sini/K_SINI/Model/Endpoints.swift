//
//  Checkpoints.swift
//  k-sini GPS point POC
//
//  Created by on 02/07/26.
//

import Foundation

struct Coordinate {
    let latitude: Double
    let longitude: Double
}

struct Endpoint: Identifiable {
    let id = UUID()
    
    let icon: String
    let name: String
    let alts: [String]
    let description: String
    
    let coordinates: [Coordinate]   // instead of a single lat/lng
}
