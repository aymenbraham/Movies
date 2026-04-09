//
//  MovieDTO.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

struct MovieDTO: Decodable {
    let id: Int
    let title: String
    let poster_path: String?
    let vote_average: Double
    let overview: String
}
