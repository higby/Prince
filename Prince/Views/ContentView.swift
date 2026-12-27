//
//  ContentView.swift
//  Prince
//
//  Created by Branden Higby on 12/1/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "crown")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Prince")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
