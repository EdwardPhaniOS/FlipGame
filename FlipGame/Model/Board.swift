//
//  Board.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import Foundation

@Observable
class Board: NSObject {
//Hold model and business logic

    static let size: Int = 8
    var rows: [[StoneColor]]
    var currentPlayer: Player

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
}
