//
//  ContentView.swift
//  Connect Four
//
//  Created by stephanie rocha marquez on 11/24/25.
//
import SwiftUI
let columns = 7
let rows = 6
struct ContentView: View {
    @State var board = Array(
        repeating: Array(repeating: 0, count: rows),
        count: columns)
    @State var currentPlayer = 1   // 1 = Red, 2 = Yellow
    @State var winnerText = ""
    @State var gameOver = false
    func resetGame() {
        board = Array(repeating: Array(repeating: 0, count: rows), count: columns)
        currentPlayer = 1
        winnerText = ""
        gameOver = false
    }
    var body: some View {
        VStack {
            Text("CONNECT FOUR")
                .font(.largeTitle)
                .bold()
                .padding(5)
            Text(currentPlayer == 1 ? "Red's Turn" : "Yellow's Turn")
                .font(.title2)
                .bold()
                .padding(.bottom, 10)
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.blue)
                    .frame(width: 400, height: 400)
                    .shadow(radius: 5)
                HStack(spacing: 6) {
                    ForEach(0..<columns, id: \.self) { col in
                        VStack(spacing: 6) {
                            ForEach((0..<rows).reversed(), id: \.self) { row in
                                Circle()
                                    .foregroundColor(circleColor(col: col, row: row))
                                    .frame(width: 50, height: 50)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.black.opacity(0.3), lineWidth: 1)
                                    )
                            }
                        }
                        .onTapGesture {
                            dropPiece(in: col)
                        }
                    }
                }
            }
        }
        .alert(isPresented: $gameOver) {
            Alert(
                title: Text(winnerText.isEmpty ? "Cat's Game!" : winnerText),
                dismissButton: .default(Text("Play Again"), action: {
                    resetGame()
                })
            )
        }
        .preferredColorScheme(.dark)
    }
    func dropPiece(in column: Int) {
        for row in 0..<rows {
            if board[column][row] == 0 {
                board[column][row] = currentPlayer
                if checkWin(player: currentPlayer) {
                    winnerText = currentPlayer == 1 ? "Red Wins!" : "Yellow Wins!"
                    gameOver = true
                } else if board.flatMap({ $0 }).allSatisfy({ $0 != 0 }) {
                    // Cat's game (tie)
                    winnerText = ""
                    gameOver = true
                } else {
                    // Switch player only if game is not over
                    currentPlayer = currentPlayer == 1 ? 2 : 1
                }
                break
            }
        }
    }
    func checkWin(player: Int) -> Bool {
        // Horizontal
        for col in 0..<(columns - 3) {
            for row in 0..<rows {
                if board[col][row] == player &&
                    board[col+1][row] == player &&
                    board[col+2][row] == player &&
                    board[col+3][row] == player {
                    return true
                }
            }
        }
        
        // Vertical
        for col in 0..<columns {
            for row in 0..<(rows - 3) {
                if board[col][row] == player &&
                    board[col][row+1] == player &&
                    board[col][row+2] == player &&
                    board[col][row+3] == player {
                    return true
                }
            }
        }
        
        // DiagonalUp
        for col in 0..<(columns - 3) {
            for row in 0..<(rows - 3) {
                if board[col][row] == player &&
                    board[col+1][row+1] == player &&
                    board[col+2][row+2] == player &&
                    board[col+3][row+3] == player {
                    return true
                }
            }
        }
        
        // DiagonalDown
        for col in 0..<(columns - 3) {
            for row in 3..<rows {
                if board[col][row] == player &&
                    board[col+1][row-1] == player &&
                    board[col+2][row-2] == player &&
                    board[col+3][row-3] == player {
                    return true
                }
            }
        }
        return false
    }
    func circleColor(col: Int, row: Int) -> Color {
        if board[col][row] == 1 {
            return .red
        } else if board[col][row] == 2 {
            return .yellow
        } else {
            return Color.white.opacity(0.2)
        }
        
    }
}
#Preview {
    ContentView()
}


