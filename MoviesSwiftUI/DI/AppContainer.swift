//
//  AppContainer.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

final class AppContainer {
    lazy var tmdbClient = TMDBClient()
    lazy var moviesRepository: MoviesRepository = MoviesRepositoryImpl(client: tmdbClient)
    lazy var getPopularMoviesUseCase: GetPopularMoviesUseCase = GetPopularMoviesUseCaseImpl(repository: moviesRepository)
}
