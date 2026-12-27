//
//  NewWindowButton.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct NewWindowButton: View {
	@Environment(\.openWindow) private var openWindow

    var body: some View {
		Button("New Prince Window") {
			openWindow(id: "main")
		}
    }
}

#Preview {
    NewWindowButton()
}
