//
//  doubleExtension.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//

import Foundation

extension Double {
    func toString(grouppingSeperator: String = ".",
                  decimalSeperator: String = ",",
                  minFractionDigit: Int = 2) -> String {
        
        let formatter = NumberFormatter()
        formatter.minimumFractionDigits = minFractionDigit
        formatter.decimalSeparator = decimalSeperator
        formatter.usesGroupingSeparator = !grouppingSeperator.isEmpty
        formatter.groupingSeparator = grouppingSeperator
        formatter.groupingSize = 3
        formatter.usesSignificantDigits = false
        formatter.minimumIntegerDigits = 1
        
        return formatter.string(from: NSNumber(value: self)) ?? ""
    }
}
