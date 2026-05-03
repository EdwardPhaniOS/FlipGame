//
//  Move.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import Foundation
import GameKit

class Move: NSObject, GKGameModelUpdate {
    var row: Int
    var col: Int
    var value: Int = 0

    init(row: Int, col: Int) {
        self.row = row
        self.col = col
    }
}


