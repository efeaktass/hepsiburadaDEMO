//
//  mediaModel.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//

import Foundation

struct MediaModel: Codable {
    
    var collectionPrice: Double?
    var artworkUrl100,
        collectionName,
        currency,
        primaryGenreName,
        country,
        trackName,
        artistName,
        shortDescription,
        longDescription,
        releaseDate: String?
}
