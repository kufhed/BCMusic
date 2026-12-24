//
//  AppRouter.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI
import Observation

@Observable
final class AppRouter {
    var path = NavigationPath()

    func push<T: Hashable>(_ route: T) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        guard !path.isEmpty else { return }
        path = NavigationPath()
    }
}
