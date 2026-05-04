//
//  SpotCategory.swift
//  TrailMark
//
//  Created by David Messer on 5/3/26.
//

import Foundation
import SwiftUI

enum SpotCategory: String, CaseIterable, Identifiable {
	case hiking = "hiking trails"
	case biking = "bike trails"
	case park = "parks"
	case water = "lakes and rivers"
	case camping = "campgrounds"
	var id: Self { self }
	var icon: String {
		switch self {
		case .hiking: "figure.hiking"
		case .biking: "bicycle"
		case .park: "tree"
		case .water: "water.waves"
		case .camping: "tent"
		}
	}
	var color: Color {
		switch self {
		case .hiking: .green
		case .biking: .orange
		case .park: .mint
		case .water: .blue
		case .camping: .brown
		}
	}
	var label: String {
		switch self {
		case .hiking: "Hiking"
		case .biking: "Biking"
		case .park: "Parks"
		case .water: "Water"
		case .camping: "Camping"
		}
	}
}
