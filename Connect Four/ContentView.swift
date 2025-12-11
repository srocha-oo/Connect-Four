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
    var body: some View {
        VStack {
            Text("CONNECT FOUR")
                .font(.largeTitle)
                .bold()
                .padding()
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.blue)
                    .frame(width: 400, height: 400)
                    .shadow(radius: 5)
                HStack(spacing: 6) {
                    ForEach(0..<columns, id: \.self) { _ in
                        VStack(spacing: 6) {
                            ForEach(0..<rows, id: \.self) { _ in
                                Circle()
                                    .foregroundColor(Color.gray.opacity(0.2))
                                    .frame(width: 50, height: 50)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.black.opacity(0.3), lineWidth: 1)
                                    )
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
