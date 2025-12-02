//
//  Extensions_TextField.swift
//  Prego
//
//  Created by owner on 8/20/19.
//  Copyright © 2019 Y2M. All rights reserved.
//

import UIKit

class KeyboardToolbar: UIToolbar {
    
    weak var targetTextField: UITextField?
    
    convenience init(targetTextField: UITextField) {
        self.init()
        self.targetTextField = targetTextField
        setupToolbar()
    }
    
    func setupToolbar() {
        sizeToFit()
        
        let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(doneButtonTapped))
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        
        items = [flexibleSpace, doneButton]
    }
    
    @objc func doneButtonTapped() {
        targetTextField?.resignFirstResponder()
    }
}



extension UITextField {
    func setIcon(_ image: UIImage) {
        let iconView = UIImageView(frame:
            CGRect(x: -10, y: 5, width: 20, height: 20))
        iconView.image = image
        let iconContainerView: UIView = UIView(frame:
            CGRect(x: -20, y: 0, width: 30, height: 30))
        iconView.image = iconView.image?.withRenderingMode(.alwaysTemplate)
        iconView.tintColor = UIColor.red
        iconView.tintColor = AppColorsManager.greenColor!
        iconContainerView.addSubview(iconView)
        rightView = iconContainerView
        rightViewMode = .always
    }
}

extension UITextField {
    func setLeftPaddingPoints(_ amount:CGFloat){
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
    func setRightPaddingPoints(_ amount:CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.rightView = paddingView
        self.rightViewMode = .always
    }
}

extension UITextField {
    @IBInspectable var PlaceholderColor : UIColor {
        get{ return self.PlaceholderColor}
        set{ self.attributedPlaceholder = NSAttributedString(string: self.placeholder != nil ? self.placeholder! : "", attributes: [NSAttributedString.Key.foregroundColor : newValue])}
    }
}


extension UIViewController {
    func hideKeyboardWhenTappedAround() {
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
}



//extension UITextField {
//    @IBInspectable var PlaceholderColor: UIColor {
//        get { return self.PlaceholderColor }
//        set {
//            let attributes = [
//                NSAttributedString.Key.foregroundColor: newValue,
//                NSAttributedString.Key.font: self.font ?? UIFont.systemFont(ofSize: 17) // Default font size
//            ]
//            
//            self.attributedPlaceholder = NSAttributedString(
//                string: self.placeholder ?? "",
//                attributes: attributes
//            )
//        }
//    }
//}


