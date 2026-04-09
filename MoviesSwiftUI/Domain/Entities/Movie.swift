//
//  Movie.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

struct Movie: Identifiable, Equatable {
    let id: Int
    let title: String
    let posterURL: URL?
    let voteAverage: Double
    let overview: String
}
