//
//  imageManger.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 02/03/2024.
//


import Foundation
import UIKit
import Kingfisher
import Alamofire

public class ImagesManager {
    
    public static func setImage(url: String, image: UIImageView){
        
        let url = URL(string: IMAGEURL + url)
        let processor = DownsamplingImageProcessor(size: image.bounds.size)
                     |> RoundCornerImageProcessor(cornerRadius: 0)
        image.kf.indicatorType = .activity
        image.kf.setImage(
            with: url,
            placeholder: UIImage(named: "app-logo"),
            options: [
                .processor(processor),
                .scaleFactor(UIScreen.main.scale),
                .transition(.fade(1)),
                .cacheOriginalImage
            ])
        {
            result in
            switch result {
            case .success(let value):
                print("Task done for: \(value.source.url?.absoluteString ?? "")")
            case .failure(let error):
                print("Job failed: \(error.localizedDescription)")
            }
        }
        
    }
    
    
    
    public static func downloadImage(url: String) -> UIImage{
        let defaultImage: UIImage = #imageLiteral(resourceName: "user")
        let mUrl = "\(IMAGEURL)\(url)"
        if let imageURL = URL(string: mUrl) {
            if let data = try? Data(contentsOf: imageURL) {
                if let image = UIImage(data: data) {
                    return image
                }
            }
        }
        return defaultImage
    }
}
