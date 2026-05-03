//
//  Move.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import Foundation

class Move: NSObject {
    var row: Int
    var col: Int

    init(row: Int, col: Int) {
        self.row = row
        self.col = col
    }
}


