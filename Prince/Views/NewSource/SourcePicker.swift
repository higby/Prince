//
//  SourcePicker.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI
import UniformTypeIdentifiers

struct SourcePicker: View {
	@State private var isPresented: Bool = false

	@Binding var sourceSelection: URL?
	
    var body: some View {
		Button(sourceSelection?.relativePath ?? "Choose a directory.") {
			isPresented.toggle()
		}
		.fileImporter(isPresented: $isPresented,
					  allowedContentTypes: [.folder]) { result in
			switch result {
			case .success(let url):
				sourceSelection = url
			case .failure(let error):
				print(error)
			}
		}
		.buttonSizing(.flexible)
    }
}
