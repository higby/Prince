//
//  PrinceApp.swift
//  Prince
//
//  Created by Branden Higby on 12/1/26.
//

import SwiftUI

@main
struct PrinceApp: App {
	@State private var isPresented: Bool = false

    var body: some Scene {
		WindowGroup(id: "main") {
			ContentView()
				.sheet(isPresented: $isPresented) {
					NewSourceSheet()
				}
				.toolbar {
					NewSourceButton(isPresented: $isPresented)
				}
        }
		.commands {
			CommandGroup(replacing: .newItem) {
				NewSourceButton(isPresented: $isPresented)
				.keyboardShortcut("N")
				
				NewWindowButton()
				.keyboardShortcut("N", modifiers: [.control, .command])
			}
		}
    }
}
