//
//  BoardView.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import SwiftUI

struct BoardView: View {
    var viewModel: GameViewModel

    var body: some View {
        Grid(horizontalSpacing: 0, verticalSpacing: 0) {
            ForEach(0..<Board.size, id: \.self) { row in
                GridRow {
                    ForEach(0..<Board.size, id: \.self) { col in
                        ZStack {
                            StoneView(color: viewModel.board.rows[row][col])

                            if viewModel.board.canMoveIn(row: row, col: col) && !viewModel.isAIThinking && !viewModel.isGameOver {
                                Button {
                                    viewModel.makeMove(row: row, col: col)
                                } label: {
                                    if viewModel.board.currentPlayer.stoneColor == .white {
                                        Color.white.opacity(0.2)
                                    } else {
                                        Color.black.opacity(0.3)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .frame(width: 60, height: 60)
                    }
                }
            }
        }
    }
}

#Preview {
    BoardView(viewModel: GameViewModel())
}
