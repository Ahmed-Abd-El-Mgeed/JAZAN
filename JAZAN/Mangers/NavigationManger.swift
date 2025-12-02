//
//  NavigationManger.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//

import Foundation
import UIKit



public class NavigationManager {
    
    static func toSplachVC(_ vc: UIViewController){
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "SplachVC") as? SplachVC {
            desVC.modalPresentationStyle = .fullScreen
            vc.present(desVC, animated: true)
        }
    }
    
    
    static func toLangaugeVC(_ vc: UIViewController){
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "LangaugeVC") as? LangaugeVC {
            desVC.modalPresentationStyle = .fullScreen
            vc.present(desVC, animated: true)
        }
    }
    
    static func toLoginVC(_ vc: UIViewController){
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "LoginVC") as? LoginVC {
            desVC.modalPresentationStyle = .fullScreen
            vc.present(desVC, animated: true)
        }
    }
    
    static func toHomeTabBarVC(_ vc: UIViewController){
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "HomeTabBarVC") as? HomeTabBarVC {
            desVC.modalPresentationStyle = .fullScreen
            vc.present(desVC, animated: true)
        }
    }
    
    
    static func toNexVC(_ vc: UIViewController,file:String,type:String) {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "NextVC") as? NextVC {
            desVC.file = file
            desVC.type = type
            desVC.modalPresentationStyle = .fullScreen
           
            if let navigationController = vc.navigationController {
                
                navigationController.pushViewController(desVC, animated: true)
            } else {
                print("Error: The view controller doesn't have a navigation controller.")
                vc.present(desVC, animated: true)
            }
        }
    }
    
    
    
    
}
