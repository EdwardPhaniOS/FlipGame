//
//  GameViewModel.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import Foundation
import GameplayKit

@Observable
class GameViewModel {
//Prepare data for view

    var board: Board

    var strategist: GKMinmaxStrategist = GKMinmaxStrategist()
    var isAIThinking: Bool = false
    var isGameOver: Bool = false

    var hasValidMove: Bool {
        for row in 0..<Board.size {
            for col in 0..<Board.size {
                if board.canMoveIn(row: row, col: col) {
                    return true
                }
            }
        }

        return false
    }

    init() {
        board = Board()
        strategist.maxLookAheadDepth = 3
        strategist.gameModel = board

        board.rows[3][3] = .white
        board.rows[3][4] = .black
        board.rows[4][3] = .white
        board.rows[4][4] = .black
    }

    func makeMove(row: Int, col: Int) {
        board.makeMove(row: row, col: col)
        updateGameState()

        if board.currentPlayer.stoneColor == .white && isGameOver == false {
            makeAIMove()
        }
    }

    func makeAIMove() {
        isAIThinking = true

        Task {
            try await Task.sleep(for: .seconds(1))

            guard let bestMove = strategist.bestMove(for: board.currentPlayer) as? Move
            else {
                isAIThinking = false
                updateGameState()
                return
            }

            board.rows[bestMove.row][bestMove.col] = .choice

            try await Task.sleep(for: .seconds(1))

            board.rows[bestMove.row][bestMove.col] = .empty
            makeMove(row: bestMove.row, col: bestMove.col)
            isAIThinking = false
            updateGameState()

            //If opponent was skipped
            if board.currentPlayer.stoneColor == .white && isGameOver == false {
                makeAIMove()
            }
        }
    }

    func updateGameState() {
        if hasValidMove { return }

        board.currentPlayer = board.currentPlayer.opponent

        if hasValidMove { return }

        isGameOver = true
    }


}
