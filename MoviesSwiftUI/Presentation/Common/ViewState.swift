//
//  ViewState.swift
//  MoviesSwiftUI
//
//  Created by aymen braham on 20/02/2026.
//

import Foundation

enum ViewState<T> {
    case loading
    case data(T)
    case error(String)
}
