//
//  PopularMoviesResponseDTO.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

struct PopularMoviesResponseDTO: Decodable {
    let results: [MovieDTO]
}
