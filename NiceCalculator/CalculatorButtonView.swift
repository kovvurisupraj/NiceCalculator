//
//  CalculatorButtonView.swift
//  NiceCalculator
//
//  Created by Supraj Kovvuri on 12/1/25.
//

import Foundation
import SwiftUI

struct CalculatorButtonView: View {
    
    let button: CalcButton
    let action: () -> Void
    
    var body: some View {
       
            
            Button(action: action) {
                Text(button.rawValue)
                    .font(.system(size: 32))
                    .frame(width: 70, height: 70)
                    //.foregroundColor(button.foregroundColor)
                    //.background(button.backgroundColor)
                    .cornerRadius(35)
                    .frame(maxWidth: .infinity, alignment: .leading) // keep left alignment within geometry
            }
        
        .frame(height: 70) // maintain button height for the row layout
    }
}
