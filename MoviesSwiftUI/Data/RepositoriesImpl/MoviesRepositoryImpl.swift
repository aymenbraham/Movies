//
//  MoviesRepositoryImpl.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

final class MoviesRepositoryImpl: MoviesRepository {
    private let client: TMDBClient
    
    init(client: TMDBClient) {
        self.client = client
    }
    
    func fetchPopularMovies() async throws -> [Movie] {
        let response: PopularMoviesResponseDTO = try await client.get("movie/popular", query: [
            URLQueryItem(name: "language", value: "fr-FR"),
            URLQueryItem(name: "page", value: "1")
        ])
        return response.results.map(MovieMapper.toEntity)
    }
}
