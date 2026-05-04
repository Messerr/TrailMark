//
//  Place.swift
//  TrailMark
//
//  Created by David Messer on 5/3/26.
//

import Foundation
import MapKit
import SwiftUI

struct Place: Identifiable, Hashable {
	let id = UUID()
	let name: String
	let coordinate: CLLocationCoordinate2D
	let address: String?
	let phoneNumber: String?
	let url: URL?
	let category: SpotCategory
	
	func hash(into hasher: inout Hasher) {
		hasher.combine(id)
	}
	static func == (lhs: Place, rhs: Place) -> Bool {
		lhs.id == rhs.id
	}
	
	init(from mapItem: MKMapItem, category: SpotCategory) {
		self.name = mapItem.name ?? "Unknown"
		self.coordinate = mapItem.location.coordinate
		self.address = mapItem.address?.description
		self.phoneNumber = mapItem.phoneNumber
		self.url = mapItem.url
		self.category = category
	}
}
