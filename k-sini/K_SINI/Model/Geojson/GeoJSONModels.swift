//
//  GeoJSONModels.swift
//  k-sini GPS point POC
//
//  Mirrors just the fields we actually need from the GeoJSON file —
//  not the full spec, and not everything the friend's version parsed.
//

import Foundation

struct GeoJSONFeatureCollection: Decodable {
    let type: String
    let features: [GeoJSONFeature]
}

struct GeoJSONFeature: Decodable {
    let type: String
    let properties: GeoJSONProperties
    let geometry: GeoJSONGeometry
    // bbox intentionally skipped — not needed for nearest-point detection.
    // If you ever need "does this coordinate fall within this feature's
    // bounding box" logic (e.g. quick region checks before an expensive
    // point-in-polygon test), that's what bbox is for. Not your job right now.
}

struct GeoJSONGeometry {
    let type: String
    // normalized regardless of shape — always ends up as a flat list
    // of [longitude, latitude] pairs, one Endpoint's worth of points
    let points: [[Double]]
}

extension GeoJSONGeometry: Decodable {

    enum CodingKeys: String, CodingKey {
        case type
        case coordinates
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        type = try container.decode(String.self, forKey: .type)

        switch type {

        case "Point":
            // a single [lon, lat] pair — wrap it so `points` stays consistent
            let single = try container.decode([Double].self, forKey: .coordinates)
            points = [single]

        case "LineString", "MultiPoint":
            // already a flat list of [lon, lat] pairs
            points = try container.decode([[Double]].self, forKey: .coordinates)

        case "Polygon":
            // array of rings (outer boundary + optional holes) —
            // we only care about the outer ring for nearest-point purposes
            let rings = try container.decode([[[Double]]].self, forKey: .coordinates)
            points = rings.first ?? []

        default:
            // unknown geometry type — don't crash, just skip it
            points = []
        }
    }
}

struct GeoJSONName: Codable {
    let en: String?
    let id: String?
    let alts: [String]?
    let key: String?
}

struct GeoJSONProperties: Codable {
    let markerColor: String?
    let markerSize: String?
    let markerSymbol: String?
    let stationId: String?
    let name: GeoJSONName? // optional
    let level: String
    let id: String?

    enum CodingKeys: String, CodingKey {
        case markerColor = "marker-color"
        case markerSize = "marker-size"
        case markerSymbol = "marker-symbol"
        case stationId = "station_id"
        case name
        case level
        case id = "@id"
    }

    // custom decoding because "level" might be authored as either
    // a number (2) or a string ("2") depending on who typed the file —
    // your friend's own code had to guard against this same inconsistency.
    // normalizing to String here means nothing downstream has to care.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        markerColor = try container.decodeIfPresent(String.self, forKey: .markerColor)
        markerSize = try container.decodeIfPresent(String.self, forKey: .markerSize)
        markerSymbol = try container.decodeIfPresent(String.self, forKey: .markerSymbol)
        stationId = try container.decodeIfPresent(String.self, forKey: .stationId)
        name = try container.decodeIfPresent(GeoJSONName.self, forKey: .name)
        id = try container.decodeIfPresent(String.self, forKey: .id)

        if let levelInt = try? container.decode(Int.self, forKey: .level) {
            level = "\(levelInt)"
        } else {
            level = try container.decodeIfPresent(String.self, forKey: .level) ?? "G"
        }
    }
}
