//
//  MoviesListViewModel.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//
import Foundation
import Combine

@MainActor
final class MoviesListViewModel: ObservableObject {
    
    @Published private(set) var state: ViewState<[Movie]> = .loading
    private let getPopularMovie: GetPopularMoviesUseCase
    
    init(getPopularMovie: GetPopularMoviesUseCase) {
        self.getPopularMovie = getPopularMovie
    }
    
    func load() async {
        state = .loading
        do {
            let movies = try await getPopularMovie.execute()
            state = .data(movies)
        } catch let appError as AppError {
            state = .error(appError.message)
        } catch {
            state =  .error(AppError.unknown(error.localizedDescription).message)
        }
    }
    
}
