//
//  GetPopularMoviesUseCaseTests.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 21/02/2026.
//

import XCTest
@testable import MoviesSwiftUI

final class GetPopularMoviesUseCaseTests: XCTestCase {
    func test_execute_returnsMovies() async throws {
        let repo = MoviesRepositoryMock()
        repo.result = .success([
            Movie(id: 1, title: "Test", posterURL: nil, voteAverage: 7.5, overview: "Desc")
        ])

        let useCase = GetPopularMoviesUseCaseImpl(repository: repo)
        let movies = try await useCase.execute()

        XCTAssertEqual(movies.count, 1)
        XCTAssertEqual(movies.first?.title, "Test")
    }
}
