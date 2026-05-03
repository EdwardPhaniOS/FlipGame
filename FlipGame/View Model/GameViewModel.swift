//
//  GameViewModel.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import Foundation

@Observable
class GameViewModel {
//Prepare data for view

    var board: Board

    init() {
        board = Board()

        board.rows[3][3] = .white
        board.rows[3][4] = .black
        board.rows[4][3] = .white
        board.rows[4][4] = .black
    }

    func makeMove(row: Int, col: Int) {
        board.makeMove(row: row, col: col)
    }
}
