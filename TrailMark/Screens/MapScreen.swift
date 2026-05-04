//
//  MapScreen.swift
//  TrailMark
//
//  Created by David Messer on 5/2/26.
//

import SwiftUI
import MapKit

struct MapScreen: View {
    @State private var position: MapCameraPosition = .userLocation(fallback: .automatic)
    @State private var mapStyle: MapStyle = .standard
    var body: some View {
        Map(position: $position) {
            UserAnnotation()
        }
        .mapStyle(mapStyle)
        .mapControls {
            MapUserLocationButton()
            MapCompass()
            MapScaleView()
        }
        .safeAreaInset(edge: .bottom) {
            VStack {
                Picker("Style", selection: $mapStyle) {
                    Text("Standard").tag(MapStyle.standard)
                    Text("Satellite").tag(MapStyle.imagery)
                    Text("Hybrid").tag(MapStyle.hybrid)
                }
                .pickerStyle(.segmented)
            }
            .padding()
            .background(.ultraThinMaterial)
        }
    }
}

#Preview {
    MapScreen()
}
