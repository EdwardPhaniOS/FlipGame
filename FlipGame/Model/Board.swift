//
//  Board.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import Foundation
import GameplayKit

@Observable
class Board: NSObject, GKGameModel {
//Hold model and business logic

    static let size: Int = 8
    var rows: [[StoneColor]]
    var currentPlayer: Player

    var players: [any GKGameModelPlayer]? {
        return Player.allPlayers
    }

    var activePlayer: (any GKGameModelPlayer)? {
        return currentPlayer
    }

    let moves: [Move] = [
        Move(row: -1, col: -1),
        Move(row: -1, col: 0),
        Move(row: -1, col: 1),
        Move(row: 0, col: -1),
        Move(row: 0, col: 1),
        Move(row: 1, col: -1),
        Move(row: 1, col: 0),
        Move(row: 1, col: 1)
    ]

    override init() {
        self.rows = Array(repeating: Array(repeating: .empty, count: Board.size),
                          count: Board.size)
        self.currentPlayer = Player.allPlayers[0]
    }

    func isInBounds(row: Int, col: Int) -> Bool {
        return row >= 0 && col >= 0 && row < Board.size && col < Board.size
    }

    func canMoveIn(row: Int, col: Int) -> Bool {
        if isInBounds(row: row, col: col) == false { return false }

        if rows[row][col] != .empty { return false }

        for move in moves {
            var currentRow = row + move.row
            var currentCol = col + move.col
            var opponent = 0

            while isInBounds(row: currentRow, col: currentCol) && rows[currentRow][currentCol] == currentPlayer.opponent.stoneColor {
                currentRow += move.row
                currentCol += move.col
                opponent += 1
            }

            if opponent > 0 && isInBounds(row: currentRow, col: currentCol) && rows[currentRow][currentCol] == currentPlayer.stoneColor {
                return true
            }
        }

        return false
    }

    func makeMove(row: Int, col: Int) {
        rows[row][col] = currentPlayer.stoneColor

        for move in moves {
            var mightCapture: [Move] = []
            var currentRow = row + move.row
            var currentCol = col + move.col

            while isInBounds(row: currentRow, col: currentCol) && rows[currentRow][currentCol] == currentPlayer.opponent.stoneColor {
                mightCapture.append(Move(row: currentRow, col: currentCol))
                currentRow += move.row
                currentCol += move.col
            }

            if mightCapture.isEmpty == false && isInBounds(row: currentRow, col: currentCol) && rows[currentRow][currentCol] == currentPlayer.stoneColor {
                for capture in mightCapture {
                    rows[capture.row][capture.col] = currentPlayer.stoneColor
                }
            }
        }

        currentPlayer = currentPlayer.opponent
    }

    func gameModelUpdates(for player: any GKGameModelPlayer) -> [any GKGameModelUpdate]? {
        //Provide game kit valid model to apply (valid moves)
        var moves: [Move] = []

        for row in 0..<Board.size {
            for col in 0..<Board.size {
                if canMoveIn(row: row, col: col) {
                    moves.append(.init(row: row, col: col))
                }
            }
        }

        return moves.isEmpty ? nil : moves
    }

    func apply(_ gameModelUpdate: any GKGameModelUpdate) {
        //Game kit apply each valid model (valid move) in copied version of game model
        guard let move = gameModelUpdate as? Move else { return }
        makeMove(row: move.row, col: move.col)
    }

    func getScores() -> (black: Int, white: Int) {
        var black = 0
        var white = 0

        for row in rows {
            for stone in row {
                if stone == .black {
                    black += 1
                } else if stone == .white {
                    white += 1
                }
            }
        }

        return (black, white)
    }

    func score(for player: any GKGameModelPlayer) -> Int {
        //Game kit calculate score and store the score
        guard let playerObj = player as? Player else { return 0 }

        let scores = getScores()

        var score: Int
        if playerObj.stoneColor == .black {
            score = scores.black - scores.white
        } else {
            score = scores.white - scores.black
        }

        let corners = [(0, 0), (0, 7), (7, 0), (7, 7)]

        for (row, col) in corners {
            if rows[row][col] == playerObj.stoneColor {
                score += 10
            } else if rows[row][col] == playerObj.opponent.stoneColor {
                score -= 10
            }
        }

        return score
    }

    func setGameModel(_ gameModel: GKGameModel) {
        guard let board = gameModel as? Board else { return }
        self.currentPlayer = board.currentPlayer
        rows = board.rows
    }

    func copy(with zone: NSZone? = nil) -> Any {
        //Create copied version of game model and set its state
        let copy = Board()
        copy.setGameModel(self)
        return copy
    }

}
