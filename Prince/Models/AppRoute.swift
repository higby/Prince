//
//  AppRoute.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

enum AppRoute: CaseIterable {
	case sources
	case movies
	case tvShows
	
	var title: String {
		switch self {
		case .sources:
			"Sources"
		case .movies:
			"Movies"
		case .tvShows:
			"TV Shows"
		}
	}
	
	var systemImage: String {
		switch self {
		case .sources:
			"server.rack"
		case .movies:
			"film"
		case .tvShows:
			"tv"
		}
	}
	
	@ViewBuilder
	func view() -> some View {
		switch self {
		case .sources:
			SourcesView()
		case .movies:
			MoviesView()
		case .tvShows:
			TVShowsView()
		}
	}
}
