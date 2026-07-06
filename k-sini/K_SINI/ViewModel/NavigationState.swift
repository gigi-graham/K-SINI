//
//  NavigationState.swift
//  k-sini GPS point POC
//
//  Created by on 03/07/26.
//

// just for state

import Combine
import SwiftUI

class NavigationState: ObservableObject {

    @Published var start: Endpoint?
    @Published var destination: Endpoint?
    
    // new
    private var locationManager = LocationManager()
    private var endpoints: [Endpoint] = []
    
    func loadEndpoints() {
        endpoints = GeoJSONLoader.loadEndpoints(file: "station")
    }

    func detectStartingPoint() async{
        let location = await locationManager.requestOneShotLocation()
        let nearest = EndpointDetector.nearestEndpoints(current: location, endpoints: endpoints)
        start = nearest.first?.endpoint
    }
    
}
