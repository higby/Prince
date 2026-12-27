//
//  MediaSourcePicker.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI
import UniformTypeIdentifiers

struct MediaSourcePicker: View {
	@State private var isPresented: Bool = false

	@Binding var mediaSourceSelection: URL?
	
    var body: some View {
		Button(mediaSourceSelection?.relativePath ?? "Choose a directory.") {
			isPresented.toggle()
		}
		.fileImporter(isPresented: $isPresented,
					  allowedContentTypes: [.folder]) { result in
			switch result {
			case .success(let url):
				mediaSourceSelection = url
			case .failure(let error):
				print(error)
			}
		}
		.buttonSizing(.flexible)
    }
}
