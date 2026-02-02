//
//  stringExtension.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//

import Foundation

extension String {
    
    func convertDate() -> String {
        if self.count > 10 {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss'Z"
            let dateFromString: Date = dateFormatter.date(from: self)! as Date
            dateFormatter.dateFormat = "dd.MM.yyyy"
            
            return dateFormatter.string(from: dateFromString as Date)
        } else {
            return self
        }
    }
    mutating func addString(str:String)-> String {
        self.append(" " + str)
        return self
    }
}
