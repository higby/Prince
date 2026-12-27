//
//  NewSourceSheet.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI
import UniformTypeIdentifiers

struct NewSourceSheet: View {
	@State private var isPresented: Bool = false

	@State private var labelInput: String = ""
	@State private var mediaTypeInput: MediaType = .movie
	@State private var sourceInput: URL?
		
	@Environment(\.dismiss) private var dismiss
	
	var body: some View {
		Form {
			TextField("Label:", text: $labelInput)
			
			Picker("Media Type:", selection: $mediaTypeInput) {
				Text("Movies")
					.tag(MediaType.movie)
				Text("TV Shows")
					.tag(MediaType.tvShow)
					.disabled(true)
			}
			.pickerStyle(.inline)
			
			Button($sourceInput.wrappedValue?.relativePath ?? "Choose directory.") {
				isPresented.toggle()
			}
			.fileImporter(isPresented: $isPresented, allowedContentTypes: [.folder]) { result in
				switch result {
				case .success(let url):
					sourceInput = url
				case .failure(let error):
					print(error)
				}
			}
			.buttonSizing(.flexible)
			
			Button("Confirm") {
				dismiss()
			}
			.buttonStyle(.borderedProminent)
			.disabled(sourceInput == nil)
		}
		.padding()
	}
	
	
}

#Preview {
	NewSourceSheet()
}
