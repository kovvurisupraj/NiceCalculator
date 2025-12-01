//
//  ContentView.swift
//  NiceCalculator
//
//  Created by Supraj Kovvuri on 12/1/25.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = CalculatorViewModel()
    
    // Layout of the buttons
    private let buttons: [[CalcButton]] = [
        [.clear, .plusMinus, .percent, .divide],
        [.seven, .eight, .nine, .multiply],
        [.four, .five, .six, .subtract],
        [.one, .two, .three, .add],
        [.zero, .decimal, .equal]
    ]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 16) {
                Spacer()
                
                // Display
                HStack {
                    Spacer()
                    Text(viewModel.display)
                        .foregroundColor(.white)
                        .font(.system(size: 64, weight: .light, design: .default))
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal)
                }
                .padding(.bottom, 10)
                
                // Buttons
                ForEach(buttons, id: \.self) { row in
                    HStack(spacing: 12) {
                        ForEach(row, id: \.self) { button in
                            CalculatorButtonView(
                                button: button,
                                action: { handleTap(button) }
                            )
                        }
                    }
                }
            }
            .padding(.bottom, 24)
            .padding(.horizontal, 12)
        }
    }
    
    // What happens when a button is tapped
    private func handleTap(_ button: CalcButton) {
        switch button {
        case .zero, .one, .two, .three, .four,
             .five, .six, .seven, .eight, .nine:
            viewModel.inputDigit(button.rawValue)
            
        case .decimal:
            viewModel.inputDecimal()
            
        case .clear:
            viewModel.clear()
            
        case .plusMinus:
            viewModel.toggleSign()
            
        case .percent:
            viewModel.percent()
            
        case .add:
            viewModel.setOperation(.add)
        case .subtract:
            viewModel.setOperation(.subtract)
        case .multiply:
            viewModel.setOperation(.multiply)
        case .divide:
            viewModel.setOperation(.divide)
            
        case .equal:
            viewModel.calculateResult()
        }
    }
}


#Preview {
    ContentView()
}
