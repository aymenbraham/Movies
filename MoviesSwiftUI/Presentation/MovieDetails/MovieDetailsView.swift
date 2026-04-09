//
//  MovieDetailsView.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 21/02/2026.
//

import SwiftUI

struct MovieDetailsView: View {
    let movie: Movie
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                AsyncImage(url: movie.posterURL) { phase in
                    switch phase {
                    case .empty:
                        ProgressView().frame(maxWidth: .infinity, minHeight: 220)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                            .cornerRadius(12)
                    case .failure:
                        Image(systemName: "photo")
                            .frame(maxWidth: .infinity, minHeight: 220)
                    @unknown default:
                        EmptyView()
                    }
                }
                
                Text(movie.title)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("⭐️ \(movie.voteAverage, specifier: "%.1f")")
                    .foregroundStyle(.secondary)
                
                Text(movie.overview.isEmpty ? "Pas de description disponible." : movie.overview)
                    .font(.body)
            }
            .padding()
        }
        .navigationTitle("Détails")
        .navigationBarTitleDisplayMode(.inline)
    }
}
