//
//  CalculatorViewModel.swift
//  NiceCalculator
//
//  Created by Supraj Kovvuri on 12/1/25.
//

import Foundation
import Combine

class CalculatorViewModel: ObservableObject {
    
    @Published var display: String = "0"
    
    private var previousValue: Double?
    private var currentOperation: Operation?
    private var isTypingNumber = false
    
    enum Operation {
        case add, subtract, multiply, divide
    }
    
    // Input a digit 0–9
    func inputDigit(_ digit: String) {
        if isTypingNumber {
            if display == "0" {
                display = digit
            } else {
                display.append(digit)
            }
        } else {
            display = digit
            isTypingNumber = true
        }
    }
    
    // Input decimal point
    func inputDecimal() {
        if !display.contains(".") {
            display.append(".")
            isTypingNumber = true
        }
    }
    
    // Clear everything
    func clear() {
        display = "0"
        previousValue = nil
        currentOperation = nil
        isTypingNumber = false
    }
    
    // Toggle +/-
    func toggleSign() {
        let value = Double(display) ?? 0
        display = format(value * -1)
    }
    
    // Percent (simple version)
    func percent() {
        let value = Double(display) ?? 0
        display = format(value / 100)
    }
    
    // Set an operation (+, −, ×, ÷)
    func setOperation(_ op: Operation) {
        let currentValue = Double(display) ?? 0
        
        if let existingOp = currentOperation, let prev = previousValue, isTypingNumber {
            // If user taps another operation after typing, chain calculation
            let result = compute(prev, currentValue, using: existingOp)
            previousValue = result
            display = format(result)
        } else {
            previousValue = currentValue
        }
        
        currentOperation = op
        isTypingNumber = false
    }
    
    // =
    func calculateResult() {
        guard let op = currentOperation,
              let prev = previousValue else { return }
        
        let currentValue = Double(display) ?? 0
        let result = compute(prev, currentValue, using: op)
        display = format(result)
        
        previousValue = nil
        currentOperation = nil
        isTypingNumber = false
    }
    
    // MARK: - Helpers
    
    private func compute(_ a: Double, _ b: Double, using op: Operation) -> Double {
        switch op {
        case .add:      return a + b
        case .subtract: return a - b
        case .multiply: return a * b
        case .divide:   return b == 0 ? 0 : a / b
        }
    }
    
    private func format(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(Int(value))
        } else {
            return String(value)
        }
    }
}
