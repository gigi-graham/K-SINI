//
//  GeoJSONLoader.swift
//  k-sini GPS point POC
//

import Foundation

enum GeoJSONLoader {

    static func loadEndpoints(file: String) -> [Endpoint] {

        guard let url = Bundle.main.url(forResource: file, withExtension: "geojson") else {
            print("Couldn't find \(file).geojson in the app bundle")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let collection = try JSONDecoder().decode(GeoJSONFeatureCollection.self, from: data)

            return collection.features.map { feature in

                // GeoJSON pairs are [longitude, latitude] — flipped
                // from how Coordinate(latitude:longitude:) is written.
                // .points is already normalized regardless of whether the
                // source was a Point, LineString, or Polygon.
                let coordinates = feature.geometry.points.map { pair in
                    Coordinate(latitude: pair[1], longitude: pair[0])
                }
                
                return Endpoint(
                    icon: feature.properties.markerSymbol ?? "mappin.circle.fill",
                    name: feature.properties.name?.en ?? feature.properties.name?.id ?? "Unnamed",
                    alts: feature.properties.name?.alts ?? [],
                    description: feature.properties.name?.id ?? "", // change later
                    coordinates: coordinates
                )
            }

        } catch {
            // if a feature is malformed, this fails loudly in the console
            // instead of crashing the app — much easier to debug than a
            // force-cast crash with no message
            print("Failed to decode \(file).geojson: \(error)")
            return []
        }
    }

}
