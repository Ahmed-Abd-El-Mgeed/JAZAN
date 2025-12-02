//
//  SplachVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//

import UIKit

class SplachVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        toNextScreen()
    }
    
    func toNextScreen(){
        
        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: {
            if let language = DefaultManager.getLanguage(), !language.isEmpty {
                if DefaultManager.getUserDefault() == nil {
                    NavigationManager.toLoginVC(self)
                }else{
                    NavigationManager.toHomeTabBarVC(self)
                }
            } else {
                NavigationManager.toLangaugeVC(self)
            }
        })
    }

}
