//
//  MoviesRepository.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

protocol MoviesRepository {
    func fetchPopularMovies() async throws 	-> [Movie]
}
