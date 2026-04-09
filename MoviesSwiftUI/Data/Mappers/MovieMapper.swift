//
//  MovieMapper.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

enum MovieMapper {
    static func toEntity(_ dto: MovieDTO) -> Movie {
        let posterURL: URL? = {
            guard let path = dto.poster_path else { return nil }
            return TMDBConstants.imageBaseURL.appendingPathComponent(path)
        }()

        return Movie(
            id: dto.id,
            title: dto.title,
            posterURL: posterURL,
            voteAverage: dto.vote_average,
            overview: dto.overview
        )
    }
}
