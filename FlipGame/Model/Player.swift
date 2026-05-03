//
//  Player.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import Foundation
import GameKit

class Player: NSObject, GKGameModelPlayer {
    static let allPlayers: [Player] = [
        .init(stoneColor: .black),
        .init(stoneColor: .white)
    ]

    let stoneColor: StoneColor
    let playerId: Int

    var opponent: Player {
        if stoneColor == .black {
            return Player.allPlayers[1]
        } else {
            return Player.allPlayers[0]
        }
    }

    init(stoneColor: StoneColor) {
        self.stoneColor = stoneColor
        self.playerId = stoneColor.rawValue
    }
}
