//
//  BaseView.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct BaseView: View {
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
    BaseView()
}
