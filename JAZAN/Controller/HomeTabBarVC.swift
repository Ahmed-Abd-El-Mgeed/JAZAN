//
//  HomeTabBarVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//

import UIKit

class HomeTabBarVC: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set the unselected image color
        tabBar.unselectedItemTintColor =  AppColorsManager.BlueColor
        // Set the selected image color
        tabBar.tintColor = AppColorsManager.greenColor

    }
    

  

}
