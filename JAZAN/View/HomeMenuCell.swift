//
//  HomeMenuCell.swift
//  MyRes
//
//  Created by Other Logic on 11/21/19.
//  Copyright © 2019 Other Logic. All rights reserved.
//

import UIKit


class HomeMenuCell: UICollectionViewCell {
    
    @IBOutlet weak var mImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var offerImageView: UIImageView!
    
    @IBOutlet weak var itemAvialbeLabel: UILabel!
    
    override class func awakeFromNib() {
        
    }
    
    func seImage(url: String) {
        ImagesManager.setImage(url: url, image: mImageView)
        //mImageView.image = UIImage(named: url)
    }
    

}


