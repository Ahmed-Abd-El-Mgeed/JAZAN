//
//  LangaugeVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//

import UIKit

class LangaugeVC: UIViewController {
    
    
    @IBOutlet weak var arabicBtn: UIButton!
    @IBOutlet weak var englishBtn: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUi()

        // Do any additional setup after loading the view.
    }
    func setUi(){
        arabicBtn.layer.cornerRadius = 10
        englishBtn.layer.cornerRadius = 10
    }
    
    func switchLanguage(to language: String, withAnimation animation: UIView.AnimationOptions) {
        DefaultManager.saveLanguageDefault(language: language)
        L102Language.setAppleLAnguageTo(lang: language)

        let story = UIStoryboard(name: "Main", bundle: nil)

        // Find the key window scene
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let newRootViewController = story.instantiateViewController(withIdentifier: "LoginVC") as? LoginVC,
           let previousRootViewController = window.rootViewController {
            
            // Set semantic content attribute for RTL languages
            if language == Config.Arablic {
                UIView.appearance().semanticContentAttribute = .forceRightToLeft
            } else {
                UIView.appearance().semanticContentAttribute = .forceLeftToRight
            }


            // Perform transition animation
            UIView.transition(with: window, duration: 0.5, options: animation, animations: {
                window.rootViewController = newRootViewController
            }, completion: { _ in
                // Dismiss the previous root view controller after the animation completes
                previousRootViewController.dismiss(animated: false, completion: {
                    // Clean up resources associated with the previous root view controller
                    // For example, you might want to invalidate timers, cancel network requests, etc.
                    // Make sure to perform cleanup as needed for your specific application
                })
            })
            
            // Make the window visible
            window.makeKeyAndVisible()
        }
    }
    

    @IBAction func arabicAction(_ sender: Any) {
        self.switchLanguage(to: Config.Arablic, withAnimation: .transitionFlipFromRight)
    }
    
    
    
    @IBAction func englishAction(_ sender: Any) {
        self.switchLanguage(to: Config.English, withAnimation: .transitionFlipFromLeft)

    }
    
}
