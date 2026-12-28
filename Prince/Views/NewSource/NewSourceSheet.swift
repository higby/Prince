//
//  NewSourceSheet.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct NewSourceSheet: View {
	@State private var labelInput: String = ""
	@State private var mediaTypeSelection: Source.ContentType = .movie
	@State private var mediaSourceSelection: URL?
		
	@Environment(\.dismiss) private var dismiss
	
	var body: some View {
		Form {
			TextField("Label:", text: $labelInput)
			MediaTypePicker(mediaTypeSelection: $mediaTypeSelection)
			MediaSourcePicker(mediaSourceSelection: $mediaSourceSelection)
			
			Button("Confirm") {
				dismiss()
			}
			.buttonStyle(.borderedProminent)
			.disabled(mediaSourceSelection == nil)
		}
		.padding()
	}
	
	
}

#Preview {
	NewSourceSheet()
}
