//
//  MoviesListViewModelTests.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 21/02/2026.
//

import XCTest
@testable import MoviesSwiftUI

@MainActor
final class MoviesListViewModelTests: XCTestCase {
    func test_load_success_setsDataState() async {
        let repo = MoviesRepositoryMock()
        repo.result = .success([
            Movie(id: 1, title: "A", posterURL: nil, voteAverage: 8.1, overview: "x")
        ])

        let useCase = GetPopularMoviesUseCaseImpl(repository: repo)
        let vm = MoviesListViewModel(getPopularMovie: useCase)

        await vm.load()

        switch vm.state {
        case .data(let movies):
            XCTAssertEqual(movies.count, 1)
        default:
            XCTFail("Expected data state")
        }
    }

    func test_load_failure_setsErrorState() async {
        let repo = MoviesRepositoryMock()
        repo.result = .failure(AppError.network)

        let useCase = GetPopularMoviesUseCaseImpl(repository: repo)
        let vm = MoviesListViewModel(getPopularMovie: useCase)

        await vm.load()

        switch vm.state {
        case .error:
            XCTAssertTrue(true)
        default:
            XCTFail("Expected error state")
        }
    }
}
