//
//  MediaItem.swift
//  Prince
//
//  Created by Branden Higby on 12/24/26.
//

import Foundation

class MediaItem {
	var id: String
	var title: String
	var artwork: URL
	
	init(id: String, title: String, artwork: URL) {
		self.id = id
		self.title = title
		self.artwork = artwork
	}
}
