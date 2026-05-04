//
//  MapStyleOption.swift
//  TrailMark
//
//  Created by David Messer on 5/2/26.
//

import Foundation
import MapKit
import CoreLocation

enum MapStyleOption: String, CaseIterable, Identifiable {
    case standard, satellite, hybrid
    var id: Self { self }
    var mapStyle: MapStyle {
        switch self {
        case .standard: .standard(elevation: .realistic)
        case .satellite: .imagery
        case .hybrid: .hybrid
        }
    }
    
    var label: String {
        switch self {
        case .standard: "Standard"
        case .satellite: "Satellite"
        case .hybrid: "Hybrid"
        }
    }
}
