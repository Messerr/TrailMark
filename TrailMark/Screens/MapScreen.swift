//
//  MapScreen.swift
//  TrailMark
//
//  Created by David Messer on 5/2/26.
//

import SwiftUI
import MapKit

struct MapScreen: View {
	@State private var selectedCategories: Set<SpotCategory> = [.park]
	@State private var places: [Place] = []
	@State private var visibleRegion: MKCoordinateRegion?
	@State private var selectedStyle: MapStyleOption = .standard
	@State private var position: MapCameraPosition = .userLocation(
		fallback: .region(MKCoordinateRegion(
			center: CLLocationCoordinate2D(latitude: 35.2271, longitude: -80.8431),
			span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
		))
	)
	var body: some View {
		Map(position: $position) {
			UserAnnotation()
			ForEach(places) { place in
				Annotation(place.name, coordinate: place.coordinate) {
					VStack(spacing: 0) {
						Image(systemName: place.category.icon)
							.font(.title2)
							.foregroundStyle(place.category.color)
							.padding(6)
							.background(.white, in: Circle())
							.shadow(radius: 2)
					}
				}
			}
		}
		.onMapCameraChange { context in
			visibleRegion = context.region
		}
		.mapStyle(selectedStyle.mapStyle)
		.mapControls {
			MapUserLocationButton()
			MapCompass()
			MapScaleView()
		}
		.safeAreaInset(edge: .bottom) {
			VStack {
				CategoryChipBar(selected: $selectedCategories)
				Picker("Style", selection: $selectedStyle) {
					ForEach(MapStyleOption.allCases) { style in
						Text(style.label).tag(style)
					}
				}
				.pickerStyle(.segmented)
			}
			.padding()
			.background(.ultraThinMaterial)
		}
		.onChange(of: selectedCategories) {
			Task { await searchSelectedCategories() }
		}
	}
	
	func searchSelectedCategories() async {
		guard let region = visibleRegion else { return }
		var allPlaces: [Place] = []
		
		for category in selectedCategories {
			do {
				let results = try await PlaceSearchService.search(query: category.rawValue, in: region)
				let categoryPlaces = results.map { Place(from: $0, category: category) }
				allPlaces.append(contentsOf: categoryPlaces)
			} catch {
				print("Search error for \(category.label): \(error)")
			}
		}
		
		places = allPlaces
	}
}


#Preview {
    MapScreen()
}
