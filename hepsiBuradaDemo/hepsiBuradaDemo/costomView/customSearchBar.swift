//
//  customSearchBar.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//

import Foundation
import UIKit


protocol CustomSearchBarDelegate:AnyObject {
    func textSender(str:String)
}

class customSearchBar : UISearchBar,UISearchBarDelegate{
    
    
    private var timer : Timer?
    private  var searchedText = ""
    weak var customDelegate : CustomSearchBarDelegate?
     
     override init(frame: CGRect) {
         super.init(frame: frame)
         commonInit()
     }
     
     required init?(coder aDecoder: NSCoder) {
         super.init(coder: aDecoder)
         commonInit()
     }
     
     private func commonInit() {
         self.placeholder = "Search"
         self.delegate = self
     }
    
    
     
     func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
         self.searchedText = searchBar.text ?? ""
         if searchedText.count > 2{
             timer?.invalidate()
             timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false, block: { (_) in
                 let removeEmptyString = self.searchedText.replacingOccurrences(of: " ", with: "+", options: .literal, range: nil)
                 self.customDelegate?.textSender(str: removeEmptyString)
             })
         }
     }
     func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
         self.setShowsCancelButton(true, animated: true)
     }
     func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
         self.showsCancelButton = false
     }
     func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
         self.endEditing(true)
     }
    
    
}
