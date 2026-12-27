//
//  NewSourceButton.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct NewSourceButton: View {
	@Binding var isPresented: Bool
	
	var body: some View {
		Button("New Source", systemImage: "plus") {
			isPresented = true
		}
	}
}
