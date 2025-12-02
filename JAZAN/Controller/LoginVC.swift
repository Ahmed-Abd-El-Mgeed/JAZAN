//
//  LoginVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//

import UIKit

class LoginVC: UIViewController,UITextFieldDelegate {
    
    
    @IBOutlet weak var emailField: UITextField!
    @IBOutlet weak var passwordField: UITextField!
    
    
    @IBOutlet weak var loginBtn: UIButton!
    
    var emailFieldToolbar: KeyboardToolbar?
    var passwordFieldToolbar: KeyboardToolbar?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUI()
    }
    
    func setUI(){
        Utilits.textFieldStyle(textField: emailField, imageName: "")
        Utilits.textFieldStyle(textField: passwordField, imageName: "")
        loginBtn.layer.cornerRadius = 10
        
        emailField.delegate = self
        
        // Create and set the KeyboardToolbar for the mobileField
        emailFieldToolbar = KeyboardToolbar(targetTextField: emailField)
        emailField.inputAccessoryView = emailFieldToolbar
        
        passwordField.delegate = self
        
        // Create and set the KeyboardToolbar for the mobileField
        passwordFieldToolbar = KeyboardToolbar(targetTextField: passwordField)
        passwordField.inputAccessoryView = passwordFieldToolbar
        
    }
    
    // Implement UITextFieldDelegate method to handle return key
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailField {
            passwordField.becomeFirstResponder()
        }
        return true
    }
    
    func loginNow(){
        AlertManager.checkInternet(vc: self)
        
        guard let mobile = emailField.text, !mobile.isEmpty else {
            AlertManager.showWrongAlert(alertMassege: NSLocalizedString("empty_mobile", comment: ""))
            return
        }
        
        guard let password = passwordField.text, !password.isEmpty else {
            AlertManager.showWrongAlert(alertMassege: NSLocalizedString("empty_password", comment: ""))
            return
        }
        Helper.displayLoadingIndicator()
        AppAPI.LoginMobileAPI(phone: mobile, password: password) { [weak self] (result) in
            guard let self = self else { return }
            Helper.hideLoadindIndicator()
            
            switch result {
            case .failure(let error):
                print("LoginMobileAPI failed with error: \(error)")
            case .success(let loginData):
                if loginData.valid == 1 {
                    DefaultManager.saveUserDefault(user: loginData)
                    NavigationManager.toHomeTabBarVC(self)

                }else{
                    AlertManager.showWrongAlert(alertMassege: loginData.message ?? "")
                }
                
            }
        }
    }
            
            
            
@IBAction func loginAction(_ sender: Any) {
    loginNow()
                
  }
            
            
}
