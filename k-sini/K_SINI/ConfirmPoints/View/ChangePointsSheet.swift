//
//  ChangePointsSheet.swift
//  k-sini GPS point POC
//
//  Created by on 06/07/26.
//

import SwiftUI

struct ChangePointsSheet: View {
    
    let endpoints: [Endpoint]
    let onSelect: (Endpoint) -> Void
    
    var sheetTitle: String = "Ganti Lokasi"
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        
        VStack {
            
            List {
                EndpointList(
                    title: "",
                    endpoints: endpoints, // change later
                    onSelect: onSelect,
                )
            }
  
        }
        .navigationTitle(sheetTitle)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button () {
                    dismiss()
                } label: {
                    Image (systemName: "xmark.circle.fill")
                        .foregroundStyle(Color.blue)
                }
            }
        }
        
        
        
        
        
    }
}

#Preview {
    ChangePointsSheet(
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
