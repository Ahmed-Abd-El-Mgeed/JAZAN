//
//  AlertManger.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//


import UIKit
import Foundation
import JDStatusBarNotification

public class AlertManager {
    

    
    static func showWrongAlert(alertMassege: String) {
        NotificationPresenter.shared().updateDefaultStyle { style in
            style.backgroundStyle.backgroundColor = AppColorsManager.greenColor
            style.textStyle.textColor = .white

            // Set the custom font
            if let customFont = UIFont(name: "ZahraArabic-Bold", size: UIFont.preferredFont(forTextStyle: .title3).pointSize) {
                style.textStyle.font = customFont
            } else {
                // Fallback to preferred font if custom font is not available
                style.textStyle.font = UIFont.preferredFont(forTextStyle: .title3)
            }

            // and many more options

            return style
        }

        NotificationPresenter.shared().addStyle(styleName: "wrongStyle") { style in
            NotificationPresenter.shared().present(text: alertMassege) { presenter in
                DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(2), execute: {
                    presenter.dismiss()
                })
            }
            return style
        }
    }
    
    static func checkInternet(vc: UIViewController) {
        if !Connectivity.isConnectedToInternet {
            self.showWrongAlert(alertMassege: NSLocalizedString("No_internet_connection", comment: ""))
            return
        }
    }
    
    
    
    
}
