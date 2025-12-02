//
//  UtilitisManger.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//

import Foundation
import UIKit
import Firebase


public class Utilits {
    
    public static func getDeviceToken() -> String? {
        guard let token = Messaging.messaging().fcmToken else {
            return nil
        }
        print("devicekeyToken\(token)")
        return token
    }
    
    
    static func textFieldStyle(textField: UITextField, imageName: String){
        textField.layer.cornerRadius = 6
        textField.layer.borderColor = AppColorsManager.BlueColor?.cgColor
        textField.layer.borderWidth = 1
        textField.PlaceholderColor = AppColorsManager.darkGrayColor!
        
        if DefaultManager.getLanguageDefault() == Config.English {
            textField.setLeftPaddingPoints(10)
            
            if !imageName.isEmpty {
                textField.setIcon(UIImage(named: imageName)!)
            }
        }else{
            textField.setLeftPaddingPoints(10)
            textField.setRightPaddingPoints(10)
        }
        
        
    }
    
    static func textFieldStyle(textField: UITextField, imageName: String, borderColor: UIColor){
        textField.layer.cornerRadius = 6
        textField.layer.borderColor = AppColorsManager.BlueColor?.cgColor
        textField.layer.borderWidth = 1
        if DefaultManager.getLanguageDefault() == Config.English {
            textField.setLeftPaddingPoints(10)
            if !imageName.isEmpty {
                textField.setIcon(UIImage(named: imageName)!)
            }
        }else{
            textField.setLeftPaddingPoints(10)
            textField.setRightPaddingPoints(10)
        }
        
        
    }
    
    static func textFieldStyle(textField: UITextField){
        textField.layer.cornerRadius = 6
        textField.layer.borderColor = AppColorsManager.BlueColor?.cgColor
        textField.layer.borderWidth = 1
        
        if DefaultManager.getLanguageDefault() == Config.English {
            textField.setLeftPaddingPoints(10)
        }else{
            textField.setLeftPaddingPoints(10)
            textField.setRightPaddingPoints(10)
        }
    }
    
    
    

    
    
}
