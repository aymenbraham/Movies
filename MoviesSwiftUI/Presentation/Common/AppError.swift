//
//  AppError.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

enum AppError: Error {
    case network
    case decoding
    case unknown(String)
    
    var message: String {
        switch self {
        case .network:
            return "Problème réseau. Réessaie."
        case .decoding:
            return "Erreur de lecture des données."
        case .unknown(let msg):
            return msg
        }
    }
}
