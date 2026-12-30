//
//  SidebarView.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct SidebarView: View {
	@Binding var route: AppRoute
	
	var body: some View {
		List(selection: $route) {
			ForEach(AppRoute.allCases, id:\.title) { route in
				Label(route.title, systemImage: route.systemImage)
					.tag(route)
			}
		}
	}
}
