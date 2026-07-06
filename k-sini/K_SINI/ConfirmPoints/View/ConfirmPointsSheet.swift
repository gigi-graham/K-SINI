//
//  ConfirmPointsSheet.swift
//  k-sini GPS point POC
//
//  Created by on 03/07/26.
//

// displays both start and destination. comes second

import SwiftUI

struct ConfirmPointsSheet: View {
    
    @Environment(\.dismiss) private var dismiss
//    @StateObject var points = NavigationState() // -> declares new class
    @EnvironmentObject var points: NavigationState // receiving declaration. just reading, not putting anything in the environment
    
    @Binding var editTarget: EditingTarget?
    // change which one i need to edit
    
    var body: some View {
        VStack(){ // title + rows + button
            //title
            
            Text("Pratinjau Arah")
                .font(.title3)
                .fontWeight(.bold)
                .padding(.top, 15)
            
            //rows
            
            List {
                //lokasi saat ini
                Button {
//                    onSelect(endpoint)
                    editTarget = .start
//                    dismiss()
                } label: {
                    VStack(alignment: .leading){
                        // start
                        Text("Lokasi Saat Ini")
                            .font(.footnote)
                            .foregroundColor(.primary)
                        
                        // chosen location
                        Text(points.start?.name ?? "Titik Awal")
                            .font(.title3)
                            .foregroundStyle(Color.primary)
                            .fontWeight(.bold)
                     
                        // description
                        Text(points.start?.description ?? "")
                            .font(.body)
                            .foregroundStyle(Color.secondary)
                        
                    }
                    
                }
                
                //destinasi
                Button {
//                    onSelect(endpoint)
                    editTarget = .destination
//                    dismiss()
                } label: {
                    VStack(alignment: .leading){
                        // start
                        Text("Destinasi")
                            .font(.footnote)
                            .foregroundColor(.primary)
                        
                        // chosen location
                        Text(points.destination?.name ?? "Titik Akhir")
                            .font(.title3)
                            .foregroundStyle(Color.primary)
                            .fontWeight(.bold)
                     
                        // description
                        Text(points.destination?.description ?? "")
                            .font(.body)
                            .foregroundStyle(Color.secondary)
                        
                    }
                    
                }
                
            }.padding(.top, -5)
            
            //button
            Button("Mulai Navigasi"){
                dismiss()
            }
            .frame(maxWidth: .infinity)
            .foregroundColor(.white)
            .padding(15)
            .background(Color.blue)
            .cornerRadius(50)
            .padding(.horizontal, 15)
            
        }
        .padding(.horizontal, 5)
    }
}

#Preview {
    ConfirmPointsSheet(editTarget: .constant(nil))
        .environmentObject(NavigationState())
}

