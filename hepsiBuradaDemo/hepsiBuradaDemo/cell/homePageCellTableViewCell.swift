//
//  homePageCellTableViewCell.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//

import UIKit

class homePageCellTableViewCell: UITableViewCell {
    @IBOutlet weak var imageViewCell: UIImageView!
    @IBOutlet weak var borderView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var secondBorderView: UIView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        borderView.viewBorder()
        secondBorderView.viewBorder()
        
    

        
    }
    func setupCell(model : MediaModel){
        if let imageUrl = model.artworkUrl100{
            self.imageViewCell.load(url: URL(string: imageUrl)!)
        }
        self.titleLabel.text = model.collectionName
        self.priceLabel.text = model.collectionPrice?.toString()
        self.dateLabel.text = model.releaseDate?.convertDate()
    }
    
}
