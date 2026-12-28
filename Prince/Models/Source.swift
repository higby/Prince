//
//  Source.swift
//  Prince
//
//  Created by Branden Higby on 12/22/26.
//

import Foundation

struct Source {
	var url: URL
	var contentType: ContentType
	var content: [Media]
	
	enum ContentType {
		case movie
		case tvShow
	}

}
