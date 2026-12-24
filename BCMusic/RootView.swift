//
//  ContentView.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct RootView: View {
  @State private var router = AppRouter()

  var body: some View {
    NavigationStack(path: $router.path) {
       HomeView(viewModel: HomeViewModel())
    }
    .environment(router)
  }
}

#Preview {
    RootView()
}
