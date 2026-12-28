//
//  NewSourceView.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct NewSourceView: View {
	@State private var labelInput: String = ""
	@State private var contentTypeSelection: Source.ContentType = .movie
	@State private var sourceSelection: URL?
		
	@Environment(\.dismiss) private var dismiss
	
	var body: some View {
		Form {
			TextField("Label:", text: $labelInput)
			ContentTypePicker(contentTypeSelection: $contentTypeSelection)
			SourcePicker(sourceSelection: $sourceSelection)
			
			Button("Confirm") {
				dismiss()
			}
			.buttonStyle(.borderedProminent)
			.disabled(sourceSelection == nil)
		}
		.padding()
	}
	
	
}

#Preview {
	NewSourceView()
}
