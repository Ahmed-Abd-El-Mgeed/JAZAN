//
//  ClaimVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 02/03/2024.
//

import UIKit
import DropDown
import AVFoundation
import Photos



class ClaimVC: UIViewController,UIDocumentPickerDelegate {
    
    @IBOutlet weak var viewDrop: UIView!
    @IBOutlet weak var TitleFillUI: UILabel!
    
    
    @IBOutlet weak var TitleView: UIView!
    @IBOutlet weak var titleField: UITextField!
    
    
    
    @IBOutlet weak var attachView: UIView!
    @IBOutlet weak var attachField: UILabel!
    
    @IBOutlet weak var meesegeView: UIView!
    @IBOutlet weak var massegeField: UITextField!
    
    
    
    @IBOutlet weak var firrstImg: UIImageView!
    
    var attachedFileURL: URL?

    var emailFieldToolbar: KeyboardToolbar?
    
    
    
    
    @IBOutlet weak var send: UIButton!
    
    
    let dropDown = DropDown()
  //  let SelectTicket =  ["health_risks", "lab_risks", "public_safety", "Live_buildings_and_facilities" , "other"]
    
    let SelectTicket =  [NSLocalizedString("health_risks", comment: ""), NSLocalizedString("lab_risks", comment: ""), NSLocalizedString("public_safety", comment: ""), NSLocalizedString("Live_buildings_and_facilities", comment: "") , NSLocalizedString("other", comment: "")]
    
    
    let options = [
        (key: "health_risks", value: NSLocalizedString("health_risks", comment: "")),
        (key: "lab_risks", value: NSLocalizedString("lab_risks", comment: "")),
        (key: "public_safety", value: NSLocalizedString("public_safety", comment: "")),
        (key: "Live_buildings_and_facilities", value: NSLocalizedString("Live_buildings_and_facilities", comment: "")),
        (key: "other", value: "other")
    ]

    var selectKey: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        massegeField.contentVerticalAlignment = .top
     
        
   
    }
    
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        hideKeyboardWhenTappedAround()
        
        
        // DropDown
        
        dropDown.anchorView = viewDrop
        dropDown.dataSource = options.map { $0.value }
       // dropDown.dataSource = options
        // Action triggered on selection
        
        
        dropDown.selectionAction = { [weak self] index, item in
            guard let self = self else { return }
            
            let selectedOption = options[index]
            self.TitleFillUI.text = selectedOption.value
            selectKey = selectedOption.key
        }
        
        
        // Top of drop down will be below the anchorView
        dropDown.bottomOffset = CGPoint(x: 0, y:(dropDown.anchorView?.plainView.bounds.height)!)
        // When drop down is displayed with `Direction.top`, it will be above the anchorView
        dropDown.topOffset = CGPoint(x: 0, y:-(dropDown.anchorView?.plainView.bounds.height)!)
        dropDown.direction = .bottom
        DropDown.appearance().layer.borderWidth = 1
        DropDown.appearance().cornerRadius = 10
        
        // DropView
        viewDrop.layer.borderColor = UIColor.black.cgColor
        viewDrop.layer.cornerRadius = 10.0
        viewDrop.layer.borderWidth = 1
        
        TitleView.layer.borderColor = UIColor.black.cgColor
        TitleView.layer.cornerRadius = 10.0
        TitleView.layer.borderWidth = 1
        
        attachView.layer.borderColor = UIColor.black.cgColor
        attachView.layer.cornerRadius = 10.0
        attachView.layer.borderWidth = 1
        
        
        meesegeView.layer.borderColor = UIColor.black.cgColor
        meesegeView.layer.cornerRadius = 10.0
        meesegeView.layer.borderWidth = 1
        
        send.layer.cornerRadius = 10.0

    }
    
    
   
   

        
        
        
    
    
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
         if let fileURL = urls.first {
             attachedFileURL = fileURL
             attachField.text = fileURL.lastPathComponent
             print("XXXX\(fileURL)")
             
         }
     }
    
    
    
    @IBAction func Show(_ sender: Any) {
        dropDown.show()
    }
    
    
    @IBAction func attachAction(_ sender: Any) {
        let documentPicker = UIDocumentPickerViewController(documentTypes: ["public.data"], in: .import)
        documentPicker.delegate = self
        present(documentPicker, animated: true, completion: nil)
        
    }
    
    
    @IBAction func sendAction(_ sender: Any) {
        guard let userModel = DefaultManager.getUserDefault(),
                 let userID = userModel.userID,
                 let token = userModel.accessToken else {
               AlertManager.showWrongAlert(alertMassege: NSLocalizedString("login_first", comment: ""))
               return
           }
           
           guard let title = titleField.text, !title.isEmpty,
                 let message = massegeField.text, !message.isEmpty,
                 let file = attachedFileURL,!file.absoluteString.isEmpty,
                 let contactTitle = self.selectKey, !contactTitle.isEmpty else {
               // Handle empty text fields appropriately
               return
           }
           
           Helper.displayLoadingIndicator()
           
           AppAPI.contachAPI(
               user_id: userID,
               lang: DefaultManager.getLanguageDefault(),
               token: token,
               tit: title,
               disc: message,
               file: file,
               contact: contactTitle
           ) { [weak self] result in
               guard let self = self else { return }
               Helper.hideLoadindIndicator()
               
               switch result {
               case .failure(let error):
                   AlertManager.showWrongAlert(alertMassege: NSLocalizedString("Somthing_wrong", comment: ""))
                   print("contachAPI failed with error: \(error)")
                   
               case .success(let loginData):
                   if loginData.valid == 1 {
                       AlertManager.showWrongAlert(alertMassege: NSLocalizedString("SUCESS", comment: ""))
                   } else {
                       
                       AlertManager.showWrongAlert(alertMassege: NSLocalizedString("Somthing_wrong", comment: ""))
                   }
               }
           }
    }
    
    
    
}

