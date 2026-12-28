//
//  ContentTypePicker.swift
//  Prince
//
//  Created by Branden Higby on 12/26/26.
//

import SwiftUI

struct ContentTypePicker: View {
	@Binding var contentTypeSelection: Source.ContentType

    var body: some View {
		Picker("Content Type:", selection: $contentTypeSelection) {
			Text("Movies")
				.tag(Source.ContentType.movie)
			Text("TV Shows")
				.tag(Source.ContentType.tvShow)
				.disabled(true)
		}
		.pickerStyle(.inline)
    }
}
