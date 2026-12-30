//
//  MainWindow.swift
//  Prince
//
//  Created by Branden Higby on 12/29/26.
//

import SwiftUI

struct MainWindow: Scene {
	@State private var isPresented: Bool = false
	
    var body: some Scene {
		WindowGroup(id: "main") {
			ContentView()
				.sheet(isPresented: $isPresented) {
					NewSourceView()
				}
				.toolbar {
					NewSourceButton(isPresented: $isPresented)
				}
		}
		.commands {
			MainCommands(isPresented: $isPresented)
		}
    }
}
