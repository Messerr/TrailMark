//
//  ContentView.swift
//  TrailMark
//
//  Created by David Messer on 5/2/26.
//

import SwiftUI

struct ContentView: View {
    @State private var locationManager = LocationManager()
    
    var body: some View {
        MapScreen()
            .onAppear {
                locationManager.requestPermission()
            }
    }
}

#Preview {
    ContentView()
}
