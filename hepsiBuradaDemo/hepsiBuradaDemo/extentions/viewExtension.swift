//
//  viewExtension.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//

import Foundation
import UIKit

extension UIView{
    
    func viewBorder(){
        clipsToBounds = true
        layer.borderWidth =  1.5
        layer.cornerRadius = 12.0
        layer.borderColor = UIColor.red.cgColor
    }
}

