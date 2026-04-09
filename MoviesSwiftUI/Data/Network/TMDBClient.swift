//
//  TMDBClient.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

final class TMDBClient {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func get<T: Decodable>(_ path: String, query: [URLQueryItem] = []) async throws -> T {
        var url = TMDBConstants.baseURL.appendingPathComponent(path)
        if !query.isEmpty {
            var comps = URLComponents(url: url, resolvingAgainstBaseURL: false)
            comps?.queryItems = query
            if let newURL = comps?.url { url = newURL }
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(TMDBConstants.bearerToken)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await session.data(for: request)

            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                throw AppError.network
            }

            do {
                return try JSONDecoder().decode(T.self, from: data)
            } catch {
                throw AppError.decoding
            }
        } catch let appError as AppError {
            throw appError
        } catch {
            throw AppError.network
        }
    }
}
