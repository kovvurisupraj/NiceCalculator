//
//  CalcButton.swift
//  NiceCalculator
//
//  Created by Supraj Kovvuri on 12/1/25.
//

import Foundation
import SwiftUI

enum CalcButton: String {
    case clear = "AC"
    case plusMinus = "±"
    case percent = "%"
    
    case divide = "÷"
    case multiply = "×"
    case subtract = "−"
    case add = "+"
    case equal = "="
    
    case decimal = "."
    case zero = "0"
    case one = "1"
    case two = "2"
    case three = "3"
    case four = "4"
    case five = "5"
    case six = "6"
    case seven = "7"
    case eight = "8"
    case nine = "9"
    
    var isNumber: Bool {
        switch self {
        case .zero, .one, .two, .three, .four,
             .five, .six, .seven, .eight, .nine:
            return true
        default:
            return false
        }
    }
    
    /*var backgroundColor: Color {
        switch self {
        case .add, .subtract, .multiply, .divide, .equal:
            return Color.orange
        case .clear, .plusMinus, .percent:
            return Color.gray.opacity(0.8)
        default:
            return Color.secondary.opacity(0.3)
        }
    }
    
    var foregroundColor: Color {
        switch self {
        case .clear, .plusMinus, .percent:
            return .black
        default:
            return .white
        }
    }*/
}
