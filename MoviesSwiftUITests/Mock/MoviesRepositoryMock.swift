//
//  MoviesRepositoryMock.swift
//  MoviesSwiftUITests
//
//  Created by aymen braham on 21/02/2026.
//

import Foundation
@testable import MoviesSwiftUI

final class MoviesRepositoryMock: MoviesRepository {
    var result: Result<[Movie], Error> = .success([])

    func fetchPopularMovies() async throws -> [Movie] {
        switch result {
        case .success(let movies): return movies
        case .failure(let error): throw error
        }
    }
}
