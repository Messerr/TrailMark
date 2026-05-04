//
//  PlaceSearchService.swift
//  TrailMark
//
//  Created by David Messer on 5/3/26.
//

import MapKit

enum PlaceSearchService {
	static func search(
		query: String,
		in region: MKCoordinateRegion
	) async throws -> [MKMapItem] {
		let request = MKLocalSearch.Request()
		request.naturalLanguageQuery = query
		request.region = region
		let search = MKLocalSearch(request: request)
		let response = try await search.start()
		return response.mapItems
	}
}
