//
//  EndpointDetector.swift
//  k-sini GPS point POC
//
//  Created by on 02/07/26.
//

import Foundation
import CoreLocation

struct EndpointDistance {
    let endpoint: Endpoint
    let distance: Double
}

class EndpointDetector {

    static func nearestEndpoints(
        current: CLLocation,
        endpoints: [Endpoint]
    ) -> [EndpointDistance] {

        var distances: [EndpointDistance] = []

        for endpoint in endpoints {

            let closestDistance = endpoint.coordinates
                .map { coord in
                    let saved = CLLocation(latitude: coord.latitude, longitude: coord.longitude)
                    return current.distance(from: saved)
                }
                .min()

            guard let closestDistance else { continue }

            distances.append(
                EndpointDistance(
                    endpoint: endpoint,
                    distance: closestDistance
                )
            )
        }
        
        distances.sort {
            $0.distance < $1.distance
        }

        return Array(distances.prefix(3))
    }

}
