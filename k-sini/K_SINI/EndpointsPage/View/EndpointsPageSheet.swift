//
//  EndpointsPageSheet.swift
//  k-sini GPS point POC
//
//  Created on 05/07/26.
//

import SwiftUI

struct EndpointsPageSheet: View {
    
    var title: String = "Tujuan" // change for the real deal
    let endpoints: [Endpoint]
    let onSelect: (Endpoint) -> Void
    
    var body: some View {
        
        VStack(spacing: 16){
            
            // search bar
            
            
            // list
            List {
                EndpointList(
                    title: "Terbaru",
                    endpoints: endpoints, // change later
                    onSelect: onSelect,
                    headerFont: .title3,
                    headerFontWeight: .bold,
                    headerColor: .primary
                )
                
                // second section
                EndpointList(
                    title: "Terdekat Dari Lokasimu",
                    endpoints: endpoints, // change later
                    onSelect: onSelect,
                    headerFont: .title3,
                    headerFontWeight: .bold,
                    headerColor: .primary
                )
            }
            
        }.padding(.top, 15)
        
    }
}

#Preview {
    EndpointsPageSheet(
        endpoints: [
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
        ],
        onSelect: { _ in }
    )
}
