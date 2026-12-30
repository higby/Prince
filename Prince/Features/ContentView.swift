//
//  ContentView.swift
//  Prince
//
//  Created by Branden Higby on 12/1/26.
//

import SwiftUI

struct ContentView: View {
	@State private var route: AppRoute = .sources

    var body: some View {
		NavigationSplitView {
			SidebarView(route: $route)
		} detail: {
			route.view()
				.navigationTitle(route.title)
		}
    }
}

#Preview {
    ContentView()
}
