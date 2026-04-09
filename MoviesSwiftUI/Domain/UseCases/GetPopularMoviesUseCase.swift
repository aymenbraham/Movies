//
//  GetPopularMoviesUseCase.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

protocol GetPopularMoviesUseCase {
    func execute() async throws -> [Movie]
}

struct GetPopularMoviesUseCaseImpl: GetPopularMoviesUseCase {
    
    private let repository: MoviesRepository
    
    init(repository: MoviesRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> [Movie] {
       try await  repository.fetchPopularMovies()
    }
}
