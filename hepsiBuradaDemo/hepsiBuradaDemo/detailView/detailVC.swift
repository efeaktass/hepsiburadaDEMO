//
//  detailVC.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//
import Kingfisher
import UIKit

class detailVC: UIViewController {
    
    @IBOutlet weak var detailImageView: UIImageView!
    
    @IBOutlet weak var label1: UILabel!
    @IBOutlet weak var label2: UILabel!
    @IBOutlet weak var label3: UILabel!
    @IBOutlet weak var label4: UILabel!
    
    @IBOutlet weak var valueLabel1: UILabel!
    @IBOutlet weak var valueLabel2: UILabel!
    @IBOutlet weak var valueLabel3: UILabel!
    @IBOutlet weak var valueLabel4: UILabel!
    @IBOutlet weak var descriptionTextView: UITextView!
    var selectedMedia : MediaModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
    }
    
    func setupUI(){
        
        if var price = selectedMedia.collectionPrice?.toString(),
           let currency = selectedMedia.currency {
            price = price.addString(str: selectedMedia.currency ?? currency)
            label1.text = price
            valueLabel1.text = "Price"
        }
        if let genreName = selectedMedia.primaryGenreName {
            label2.text = genreName
            valueLabel2.text = "Primary Genre Name"
        }
        if let artistName = selectedMedia.artistName {
            label3.text = artistName
            valueLabel3.text = "Artist Name"
        }
        if let countryName = selectedMedia.country {
            label4.text = countryName
            valueLabel4.text = "Country"
        }
        if let descriptionText = selectedMedia.shortDescription {
            descriptionTextView.text = descriptionText
        }
//        detailImageView.load(url: URL(string:selectedMedia.artworkUrl100!)!)
        
        let url = URL(string:selectedMedia.artworkUrl100!)
        detailImageView.kf.setImage(with: url)
    }
    
    

}
