//
//  MoviesListView.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 21/02/2026.
//

import SwiftUI

struct MoviesListView: View {
    @StateObject private var viewModel: MoviesListViewModel
    
    init(viewModel: MoviesListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Films")
        }
        .task {
            await viewModel.load()
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Chargement...")
        case .error(let message):
            VStack(spacing: 12) {
                Text(message).multilineTextAlignment(.center)
                Button("Réessayer") {
                    Task { await viewModel.load() }
                }
            }
            .padding()
        case .data(let movies):
            List(movies) { movie in
                NavigationLink {
                    MovieDetailsView(movie: movie)
                } label: {
                    MovieRow(movie: movie)
                }
            }
        }
    }
}
