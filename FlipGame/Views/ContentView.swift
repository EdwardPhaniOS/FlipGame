//
//  ContentView.swift
//  FlipGame
//
//  Created by Vinh Phan on 2/5/26.
//

import SwiftUI

struct ContentView: View {
    @State private var gameViewModel = GameViewModel()

    var body: some View {
        ZStack {
            Image(.background)
                .resizable()

            Image(.board)
                .overlay {
                    BoardView(viewModel: gameViewModel)
                }
        }
    }
}

#Preview {
    ContentView()
}
