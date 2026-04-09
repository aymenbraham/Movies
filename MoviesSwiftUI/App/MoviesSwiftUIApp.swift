//
//  MoviesSwiftUIApp.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import SwiftUI
import SwiftData

@main
struct MoviesSwiftUIApp: App {
    private let container = AppContainer()
    
    var body: some Scene {
        WindowGroup {
            MoviesListView(viewModel: MoviesListViewModel(getPopularMovie: container.getPopularMoviesUseCase))
        }
    }
}
