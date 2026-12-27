//
//  MediaTypePicker.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct MediaTypePicker: View {
	@Binding var mediaTypeSelection: MediaType

    var body: some View {
		Picker("Media Type:", selection: $mediaTypeSelection) {
			Text("Movies")
				.tag(MediaType.movie)
			Text("TV Shows")
				.tag(MediaType.tvShow)
				.disabled(true)
		}
		.pickerStyle(.inline)
    }
}
