//
//  ContentView.swift
//  MemoryGame
//
//  Created by Sterling Martinez on 10/10/25.
//

import SwiftUI

struct Card: Identifiable {
    let id = UUID()
    var symbol: String
    var isFaceUp: Bool = false
    var isMatched: Bool = false
}

struct ContentView: View {
    enum BoardSize: String, CaseIterable, Identifiable {
        case small = "Small (6 cards)"
        case medium = "Medium (12 cards)"
        case large = "Large (30 cards)"
        
        var id: String { self.rawValue }
        
        var pairCount: Int {
            switch self {
            case .small: return 3
            case .medium: return 6
            case .large: return 15
            }
        }
        
        var columns: [GridItem] {
            switch self {
            case .small, .medium:
                return Array(repeating: GridItem(.flexible(minimum: 60, maximum: 100), spacing: 8), count: 3)
            case .large:
                return Array(repeating: GridItem(.flexible(minimum: 50, maximum: 80), spacing: 6), count: 5)
            }
        }
    }
    
    @State private var cards: [Card] = []
    @State private var selectedIndices: [Int] = []
    @State private var matchedCount: Int = 0
    @State private var boardSize: BoardSize = .medium
    @State private var showingSizeSelector = false
    
    private let symbols = ["🐶", "🐱", "🐭", "🐹", "🐰", "🦊", "🐻", "🐼", "🦁", "🐨", "🐯", "🐮", "🐷", "🐸", "🐵", "🦄", "🐝", "🦋", "🐞", "🦀"]
    
    var body: some View {
        VStack {
            Text("Memory Game")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()
            
            HStack {
                Text("Matches: \(matchedCount)/\(boardSize.pairCount)")
                    .font(.title2)
                
                Button(action: { showingSizeSelector = true }) {
                    Image(systemName: "gearshape")
                        .font(.title2)
                }
                .padding(.leading, 20)
            }
            .padding(.bottom, 5)
            
            // Game board with scroll view for smaller screens
            ScrollView {
                LazyVGrid(columns: boardSize.columns, spacing: 8) {
                    ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
                        CardView(card: card)
                            .frame(height: boardSize == .large ? 80 : 100)
                            .onTapGesture {
                                handleCardTap(at: index)
                            }
                            .opacity(card.isMatched ? 0 : 1)
                            .animation(.easeInOut, value: cards[index].isMatched)
                    }
                }
                .padding(.horizontal)
            }
            .frame(maxHeight: .infinity)
            
            // New Game Button
            Button(action: startNewGame) {
                Text("New Game")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.top, 20)
        }
        .sheet(isPresented: $showingSizeSelector) {
            NavigationView {
                List {
                    ForEach(BoardSize.allCases) { size in
                        Button(action: {
                            boardSize = size
                            showingSizeSelector = false
                            startNewGame()
                        }) {
                            HStack {
                                Text(size.rawValue)
                                Spacer()
                                if boardSize == size {
                                    Image(systemName: "checkmark")
                                }
                            }
                        }
                        .foregroundColor(.primary)
                    }
                }
                .navigationTitle("Board Size")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Done") {
                            showingSizeSelector = false
                        }
                    }
                }
            }
        }
        .onAppear(perform: startNewGame)
    }
    
    private func handleCardTap(at index: Int) {
        if cards[index].isFaceUp || cards[index].isMatched || selectedIndices.count >= 2 {
            return
        }
        
        cards[index].isFaceUp = true
        selectedIndices.append(index)
        
        if selectedIndices.count == 2 {
            let firstIndex = selectedIndices[0]
            let secondIndex = selectedIndices[1]
            
            if cards[firstIndex].symbol == cards[secondIndex].symbol {
                cards[firstIndex].isMatched = true
                cards[secondIndex].isMatched = true
                matchedCount += 1
                selectedIndices.removeAll()
            } else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    withAnimation {
                        cards[firstIndex].isFaceUp = false
                        cards[secondIndex].isFaceUp = false
                    }
                    selectedIndices.removeAll()
                }
            }
        }
    }
    
    private func startNewGame() {
        let selectedSymbols = Array(symbols.prefix(boardSize.pairCount))
        let cardSymbols = (selectedSymbols + selectedSymbols).shuffled()
        
        withAnimation {
            cards = cardSymbols.map { Card(symbol: $0, isFaceUp: false, isMatched: false) }
            selectedIndices = []
            matchedCount = 0
        }
    }
}

struct CardView: View {
    let card: Card
    
    var body: some View {
        ZStack {
            let base = RoundedRectangle(cornerRadius: 8)
            
            Group {
                base.fill(Color.white)
                base.strokeBorder(lineWidth: 1.5)
                Text(card.symbol)
                    .font(.system(size: 30))
            }
            .opacity(card.isFaceUp ? 1 : 0)
            
            base.fill(Color.blue)
                .opacity(card.isFaceUp ? 0 : 1)
        }
        .rotation3DEffect(
            .degrees(card.isFaceUp ? 180 : 0),
            axis: (x: 0.0, y: 1.0, z: 0.0)
        )
        .animation(.easeInOut(duration: 0.3), value: card.isFaceUp)
    }
}

#Preview {
    ContentView()
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
