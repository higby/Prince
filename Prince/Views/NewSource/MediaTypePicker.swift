//
//  MediaTypePicker.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct MediaTypePicker: View {
	@Binding var mediaTypeSelection: Source.ContentType

    var body: some View {
		Picker("Media Type:", selection: $mediaTypeSelection) {
			Text("Movies")
				.tag(Source.ContentType.movie)
			Text("TV Shows")
				.tag(Source.ContentType.tvShow)
				.disabled(true)
		}
		.pickerStyle(.inline)
    }
}
