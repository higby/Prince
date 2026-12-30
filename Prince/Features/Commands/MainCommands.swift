//
//  MainCommands.swift
//  Prince
//
//  Created by Branden Higby on 12/29/26.
//

import SwiftUI

struct MainCommands: Commands {
	@Binding var isPresented: Bool

    var body: some Commands {
		CommandGroup(replacing: .newItem) {
			NewSourceButton(isPresented: $isPresented)
				.keyboardShortcut("N")
			
			NewWindowButton()
		}
    }
}
