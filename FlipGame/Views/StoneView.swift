//
//  StoneView.swift
//  FlipGame
//
//  Created by Vinh Phan on 3/5/26.
//

import SwiftUI

struct StoneView: View {
    var color: StoneColor
    @State var displayColor: StoneColor?
    @State var animationRotation: Double = 0

    var body: some View {
        Group {
            switch displayColor ?? color {
            case .empty:
                Color.clear
            case .choice:
                Image(.thinking)
            case .black:
                Image(.black)
            case .white:
                Image(.white)
            }
        }
        .scaleEffect(0.8)
        .onAppear {
            displayColor = color
        }
        .rotation3DEffect(.degrees(animationRotation), axis: (x: 1, y: 0, z: 0), perspective: 0)
        .onChange(of: color) { oldValue, newValue in
            if oldValue == .empty {
                displayColor = newValue
            } else {
                withAnimation(.easeIn(duration: 0.2)) {
                    animationRotation = 90
                } completion: {
                    displayColor = newValue
                    withAnimation(.easeOut(duration: 0.2)) {
                        animationRotation = 0
                    }
                }
            }
        }
    }
}

#Preview {
    StoneView(color: .black)
}
