//
//  EndpointsCoordinates.swift
//  k-sini GPS point POC
//
//  Created by on 02/07/26.
//

//1. lab 1
//2. lab 2
//3. pantry
//4. hallway
//5. toilet atas

let endpoints = [
    Endpoint(
        icon: "arrowshape.up",
        name: "Lab 1",
        alts: [],
        description: "pembuat lapar",
        coordinates: [Coordinate(latitude: -6.28861111,
                                 longitude: 106.66916667)]),
    Endpoint(
        icon: "arrowshape.left",
        name: "Hallway (Start)",
        alts: [],
        description: "sangat lapar",
        coordinates: [Coordinate(latitude: -6.30222222,
                                      longitude: 106.65222222)]),
    Endpoint(
        icon: "arrowshape.right",
        name: "Pantry",
        alts: [],
        description: "makan makan",
        coordinates: [Coordinate(latitude: -6.30194444,
                                 longitude: 106.65222222)]),
    Endpoint(
        icon: "arrowshape.down",
        name: "Hallway (End)",
        alts: [],
        description: "hampir makan",
        coordinates: [Coordinate(latitude: -6.30222222,
                                 longitude: 106.65250000)])
]

//let realEndpoints = [
//    Endpoint(icon: "", name: "", description: "", latitude: 0.0, longitude: 0.0),
//]
