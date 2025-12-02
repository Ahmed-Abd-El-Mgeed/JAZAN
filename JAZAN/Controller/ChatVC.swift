//
//  ChatVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 01/03/2024.
//

import UIKit
import Alamofire
import Kingfisher
import AVFoundation
import Photos

class ChatVC: UIViewController, UITableViewDelegate, UITableViewDataSource  {
    
    
    
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var messageTextField: UITextField!
    @IBOutlet weak var sendButton: UIButton!
    @IBOutlet weak var selectImage: UIButton!
    
    
    @IBOutlet weak var messageTextFieldBottomConstraint: NSLayoutConstraint!
    
    
    
    var messages: [ChatMessage] = []
    
    var imagePicker = UIImagePickerController()
    var feedBackImageUrl = URL(string: "")
    
    var timer: Timer?
    
    
    var emailFieldToolbar: KeyboardToolbar?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        messageTextField.delegate = self
        
        // Create and set the KeyboardToolbar for the mobileField
        emailFieldToolbar = KeyboardToolbar(targetTextField: messageTextField)
        messageTextField.inputAccessoryView = emailFieldToolbar
        
        // Register keyboard notifications
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        
        
        
        
        // Set border style to rounded rectangle
        messageTextField.borderStyle = .roundedRect
        messageTextField.layer.cornerRadius = 10
        // Set border color
        messageTextField.layer.borderColor = AppColorsManager.BlueColor?.cgColor // Change UIColor.red to your desired color
        // Set border width
        messageTextField.layer.borderWidth = 1.0
        
        // Setup your table view
        tableView.delegate = self
        tableView.dataSource = self
        
        tableView.register(ChatCell.self, forCellReuseIdentifier: "ChatCell")
        tableView.separatorStyle = .none
        
        
        
        
        // Set up text field and button actions
        messageTextField.delegate = self
        sendButton.addTarget(self, action: #selector(sendButtonTapped), for: .touchUpInside)
        
        fetchChatMessages()
        
        timer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
            self?.fetchChatMessages()
        }
        
        // Run the timer on the current run loop
        if let timer = timer {
            RunLoop.current.add(timer, forMode: .common)
        }
        
        // Call the function to fetch chat messages
        
    }
    
    @objc func keyboardWillShow(notification: NSNotification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            let keyboardHeight = keyboardSize.height
            messageTextFieldBottomConstraint.constant = keyboardHeight - 70
            view.layoutIfNeeded()
        }
    }
    
    @objc func keyboardWillHide(notification: NSNotification) {
        messageTextFieldBottomConstraint.constant = 5
        view.layoutIfNeeded()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    
    @objc func sendButtonTapped() {
        let message = messageTextField.text ?? ""
        
        if let imageUrl = feedBackImageUrl {
            // If an image is selected
            if !message.isEmpty {
                // If there is text, send both text and image
                sendChatMessage(message: message, file: imageUrl)
            } else {
                // If there is no text, send only the image
                sendChatMessage(message: "", file: imageUrl)
            }
        } else if !message.isEmpty {
            // If no image is selected but there is text, send only the text
            sendChatMessage(message: message, file: URL(string: "NULL")!)
        } else {
            // Handle the case when both text and image are empty (optional)
            AlertManager.showWrongAlert(alertMassege: NSLocalizedString("empty_message", comment: ""))
        }
        
        // Clear the text field after sending the message
        messageTextField.text = ""
    }
    
    
    
//    @objc func sendButtonTapped() {
//        guard let message = messageTextField.text, !message.isEmpty else {
//            AlertManager.showWrongAlert(alertMassege: NSLocalizedString("empty_message", comment: ""))
//
//            return // Don't send empty messages
//        }
//
//        messageTextField.text = ""
//
//
//        if let imageUrl = feedBackImageUrl {
//            // If an image is selected, send it along with the message
//            sendChatMessage(message: message, file: imageUrl)
//        } else {
//            // If no image is selected, send only the message
//            sendChatMessage(message: message, file: URL(string: "NULL")!)
//        }
//
//    }
    
    //    func adDidFinish() {
    //          // Your code when the ad is finished, and you want to close the keyboard
    //          dismissKeyboard()
    //      }
    //
    //      func dismissKeyboard() {
    //          messageTextField.resignFirstResponder()
    //      }
    //
    
    
    
    // Function to fetch chat messages from the API
    func fetchChatMessages() {
        
        
        guard let userModel = DefaultManager.getUserDefault() else{
            return
        }
        
        guard let token = userModel.accessToken else{
            return
        }
        guard let chatID = userModel.chatID else{
            return
        }
        
        
        let url = "https://jazanem.com/api/chats/\(chatID)/messages"
        
        // You might want to add headers with the authorization token
        let headers: HTTPHeaders = ["Authorization": "Bearer \(token)"]
        
        // Make the network request
        //  Helper.displayLoadingIndicator()
        AF.request(url, method: .get,headers: headers).responseDecodable(of: ChatResponseModel.self) { response in
            //  Helper.hideLoadindIndicator()
            switch response.result {
            case .success(let chatResponse):
                // Assuming ChatResponse is a Codable model that matches your API response
                self.messages = chatResponse.messages!
                self.tableView.reloadData()
                
            case .failure(let error):
                print("Error fetching chat messages: \(error)")
            }
        }
    }
    
    func sendChatMessage(message: String, file: URL) {
        print("LLLLLLLLL\(file)")
        guard let userModel = DefaultManager.getUserDefault() else {
            return
        }
        guard let userID = userModel.userID else {
            return
        }
        guard let token = userModel.accessToken else {
            return
        }
        guard let chatID = userModel.chatID else {
            return
        }
        
        let url = "https://jazanem.com/api/chats/\(chatID)/messages"
        
        // Set up parameters for the POST request
        var parameters: [String: Any] = [
            "user_id": userID,
            "message": message
        ]
        
        // Add file parameter if it exists
        if !file.absoluteString.isEmpty {
            parameters["file"] = file
        }
        
        // You might want to add headers with the authorization token
        let headers: HTTPHeaders = ["Authorization": "Bearer \(token)"]
        
        // Make the network request
        AF.upload(multipartFormData: { multipartFormData in
            // Add the file URL as multipart form data
            if let imageData = try? Data(contentsOf: file) {
                multipartFormData.append(imageData, withName: "file", fileName: "image.jpg", mimeType: "image/jpeg")
            }
            
            // Add other parameters as needed
            for (key, value) in parameters {
                if let data = "\(value)".data(using: .utf8) {
                    multipartFormData.append(data, withName: key)
                }
            }
        }, to: url, method: .post, headers: headers)
        .response { response in
            switch response.result {
            case .success:
                
                // Message sent successfully, you may want to handle UI updates or reload the chat
                print("Message sent successfully")
                let sentMessage = ChatMessage(
                    message: message,
                    file: "https://jazanem.com\(file)",
                    senderName: "",
                    userType: "user", // Provide the actual userType value
                    createdAt: "" // Replace with the actual creation date
                )
                self.messages.append(sentMessage)
                self.tableView.reloadData()
                print("Message sent successfully")
                
            case .failure(let error):
                print("Error sending message: \(error)")
            }
        }
    }
    
    
    @IBAction func selectimgAction(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Take Photo", style: .default, handler: { _ in
            self.openCamera()
        }))
        
        alert.addAction(UIAlertAction(title: "Choose Photo", style: .default, handler: { _ in
            self.openGallary()
        }))
        
        alert.addAction(UIAlertAction.init(title: "Cancel", style: .cancel, handler: nil))
        
        //If you want work actionsheet on ipad then you have to use popoverPresentationController to present the actionsheet, otherwise app will crash in iPad
        switch UIDevice.current.userInterfaceIdiom {
        case .pad:
            alert.popoverPresentationController?.sourceView = sender
            alert.popoverPresentationController?.sourceRect = sender.bounds
            alert.popoverPresentationController?.permittedArrowDirections = .up
        default:
            break
        }
        
        self.present(alert, animated: true, completion: nil)
    }
    
    //MARK: - Open the camera
    func openCamera(){
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)){
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            //If you dont want to edit the photo then you can set allowsEditing to false
            imagePicker.allowsEditing = true
            imagePicker.delegate = self
            self.present(imagePicker, animated: true, completion: nil)
        }
        else{
            let alert  = UIAlertController(title: "Warning", message: "You don't have camera", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    //MARK: - Choose image from camera roll
    
    func openGallary(){
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        //If you dont want to edit the photo then you can set allowsEditing to false
        imagePicker.allowsEditing = true
        imagePicker.delegate = self
        self.present(imagePicker, animated: true, completion: nil)
    }
    
    
//    func calculatedHeightForMessage(at indexPath: IndexPath) -> CGFloat {
//        let message = messages[indexPath.row]
//
//        let label = UILabel()
//        label.numberOfLines = 0
//        label.text = message.message
//
//        let maxSize = CGSize(width: 300, height: CGFloat.greatestFiniteMagnitude)
//        let labelSize = label.sizeThatFits(maxSize)
//
//        return labelSize.height + 16 // Adjust this value based on your design
//    }
    
    func calculatedHeightForMessage(at indexPath: IndexPath) -> CGFloat {
        let message = messages[indexPath.row]

        let label = UILabel()
        label.numberOfLines = 0
        label.text = message.message
        label.font = UIFont.systemFont(ofSize: 17) // Set the appropriate font for the label

        let maxSize = CGSize(width: 300, height: CGFloat.greatestFiniteMagnitude)
        let labelSize = label.sizeThatFits(maxSize)

        let imageHeight: CGFloat = 100 // Set the height of the image

        return labelSize.height + imageHeight + 16 // Adjust this value based on your design
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Calculate and return the height based on the content of the message
        // You may use Auto Layout's systemLayoutSizeFitting method here
        return calculatedHeightForMessage(at: indexPath)
    }
    
    
    
    // UITableView methods to display chat messages
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return messages.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ChatCell", for: indexPath) as! ChatCell
        let message = messages[indexPath.row]
        // Configure the cell with the message data
        cell.backgroundColor = .clear
        cell.configure(with: message, currentUser: messages[indexPath.row].userType ?? "", imgUrl: messages[indexPath.row].file ?? "")
        return cell
    }
}

class ChatCell: UITableViewCell {

    let sentMessageImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    let receivedMessageImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    let sentMessageLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        return label
    }()

    let receivedMessageLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        contentView.addSubview(sentMessageImageView)
        contentView.addSubview(receivedMessageImageView)
        contentView.addSubview(sentMessageLabel)
        contentView.addSubview(receivedMessageLabel)

        NSLayoutConstraint.activate([
            // ... existing constraints ...

            sentMessageImageView.heightAnchor.constraint(equalToConstant: 100), // Set the desired height
            receivedMessageImageView.heightAnchor.constraint(equalToConstant: 100), // Set the desired height

            sentMessageLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            sentMessageLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            sentMessageLabel.topAnchor.constraint(equalTo: sentMessageImageView.bottomAnchor, constant: 8), // Add spacing between image and label
            sentMessageLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 300),

            receivedMessageLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            receivedMessageLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            receivedMessageLabel.topAnchor.constraint(equalTo: receivedMessageImageView.bottomAnchor, constant: 8), // Add spacing between image and label
            receivedMessageLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 300)
        ])

        sentMessageLabel.setContentHuggingPriority(.required, for: .horizontal)
        receivedMessageLabel.setContentHuggingPriority(.required, for: .horizontal)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with message: ChatMessage, currentUser: String, imgUrl: String) {
        // Assuming currentUser is the identifier of the sender

        // Hide both labels by default
        sentMessageLabel.isHidden = true
        receivedMessageLabel.isHidden = true

        if currentUser == "admin" {
            // Message is sent by the current user
            sentMessageLabel.isHidden = false
            sentMessageLabel.textAlignment = .left
            receivedMessageLabel.text = nil
            sentMessageLabel.text = message.message
            ImagesManager.setImage(url: imgUrl, image: sentMessageImageView)
        } else {
            // Message is received from another user
            receivedMessageLabel.isHidden = false
            receivedMessageLabel.textAlignment = .right
            sentMessageLabel.text = nil
            receivedMessageLabel.text = message.message
            ImagesManager.setImage(url: imgUrl, image: receivedMessageImageView)
        }
    }

}

//class ChatCell: UITableViewCell {
//
//    let sentMessageImageView: UIImageView = {
//        let imageView = UIImageView()
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        imageView.contentMode = .scaleAspectFit
//        return imageView
//    }()
//
//    let receivedMessageImageView: UIImageView = {
//        let imageView = UIImageView()
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        imageView.contentMode = .scaleAspectFit
//        return imageView
//    }()
//
//    let sentMessageLabel: UILabel = {
//        let label = UILabel()
//        label.translatesAutoresizingMaskIntoConstraints = false
//        label.numberOfLines = 0
//        return label
//    }()
//
//    let receivedMessageLabel: UILabel = {
//        let label = UILabel()
//        label.translatesAutoresizingMaskIntoConstraints = false
//        label.numberOfLines = 0
//        return label
//    }()
//
//    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
//        super.init(style: style, reuseIdentifier: reuseIdentifier)
//
//        contentView.addSubview(sentMessageImageView)
//        contentView.addSubview(receivedMessageImageView)
//        contentView.addSubview(sentMessageLabel)
//        contentView.addSubview(receivedMessageLabel)
//
//        NSLayoutConstraint.activate([
//            // ... existing constraints ...
//
//            sentMessageImageView.heightAnchor.constraint(equalToConstant: 100), // Set the desired height
//            receivedMessageImageView.heightAnchor.constraint(equalToConstant: 100), // Set the desired height
//
//            sentMessageLabel.leadingAnchor.constraint(greaterThanOrEqualTo: contentView.leadingAnchor, constant: 16),
//            sentMessageLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
//            sentMessageLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
//            sentMessageLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 300),
//
//            receivedMessageLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
//            receivedMessageLabel.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -16),
//            receivedMessageLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
//            receivedMessageLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 300)
//        ])
//
//        sentMessageLabel.setContentHuggingPriority(.required, for: .horizontal)
//        receivedMessageLabel.setContentHuggingPriority(.required, for: .horizontal)
//    }
//
//    required init?(coder aDecoder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
////    func configure(with message: ChatMessage, currentUser: String,imgUrl:String) {
////        // Assuming currentUser is the identifier of the sender
////
////        if currentUser == "admin" {
////            // Message is sent by the current user
////            sentMessageLabel.textAlignment = .left
////            receivedMessageLabel.text = nil
////            sentMessageLabel.text = message.message
////             ImagesManager.setImage(url: imgUrl, image: sentMessageImageView)
////        } else {
////            // Message is received from another user
////            receivedMessageLabel.textAlignment = .right
////            sentMessageLabel.text = nil
////            receivedMessageLabel.text = message.message
////              ImagesManager.setImage(url: imgUrl, image: receivedMessageImageView)
////        }
////    }
//
//    func configure(with message: ChatMessage, currentUser: String, imgUrl: String) {
//        // Assuming currentUser is the identifier of the sender
//
//        // Hide both labels by default
//        sentMessageLabel.isHidden = true
//        receivedMessageLabel.isHidden = true
//
//        if currentUser == "admin" {
//            // Message is sent by the current user
//            sentMessageLabel.isHidden = false
//            sentMessageLabel.textAlignment = .left
//            receivedMessageLabel.text = nil
//            sentMessageLabel.text = message.message
//            ImagesManager.setImage(url: imgUrl, image: sentMessageImageView)
//        } else {
//            // Message is received from another user
//            receivedMessageLabel.isHidden = false
//            receivedMessageLabel.textAlignment = .right
//            sentMessageLabel.text = nil
//            receivedMessageLabel.text = message.message
//            ImagesManager.setImage(url: imgUrl, image: receivedMessageImageView)
//        }
//    }
//
//
//}


extension ChatVC: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        sendButtonTapped()
        return true
    }
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.returnKeyType = .send
    }
    
    
    
}


extension ChatVC: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        // Get the image from the info dictionary.
        // If no need to edit the photo, use `UIImagePickerController.InfoKey.originalImage`
        // instead of `UIImagePickerController.InfoKey.editedImage`.
        if let editedImage = info[.editedImage] as? UIImage {
            // Uncomment the following line if you want to update the profile image.
            // self.imgProfile.image = editedImage
            print("Image: \(editedImage)")
            
            // Convert the image to JPEG data.
            if let imageData = editedImage.jpegData(compressionQuality: 0.8) {
                // Create a temporary file URL.
                let fileManager = FileManager.default
                let temporaryDirectory = NSTemporaryDirectory()
                let fileName = "image.jpg"
                let temporaryFileURL = URL(fileURLWithPath: temporaryDirectory).appendingPathComponent(fileName)
                
                do {
                    // Save the image data to the temporary file.
                    try imageData.write(to: temporaryFileURL)
                    
                    // Use the temporaryFileURL as needed (e.g., send it to an API).
                    print("Temporary File URL: \(temporaryFileURL)")
                    feedBackImageUrl = temporaryFileURL
                    
                    // Perform API request with temporaryFileURL.
                    
                } catch {
                    // Handle error while saving the image data.
                    print("Error saving image data: \(error)")
                }
            }
        }
        
        // Dismiss the UIImagePickerController after selection.
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
}







//    func calculatedHeightForMessage(at indexPath: IndexPath) -> CGFloat {
//        let message = messages[indexPath.row]
//
//        let cell = tableView.dequeueReusableCell(withIdentifier: "ChatCell") as! ChatCell
//        cell.configure(with: message, currentUser: "admin", imgUrl: "yourImageUrl") // Replace "admin" and "yourImageUrl" with actual values
//
//        let maxSize = CGSize(width: 300, height: CGFloat.greatestFiniteMagnitude)
//        let size = cell.contentView.systemLayoutSizeFitting(maxSize, withHorizontalFittingPriority: .required, verticalFittingPriority: .fittingSizeLevel)
//
//        return size.height
//    }
//
//class ChatCell: UITableViewCell {
//
//    let messageImageView: UIImageView = {
//        let imageView = UIImageView()
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        imageView.contentMode = .scaleAspectFit
//        return imageView
//    }()
//
//    let messageLabel: UILabel = {
//        let label = UILabel()
//        label.translatesAutoresizingMaskIntoConstraints = false
//        label.numberOfLines = 0
//        return label
//    }()
//
//    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
//        super.init(style: style, reuseIdentifier: reuseIdentifier)
//
//        contentView.addSubview(messageImageView)
//        contentView.addSubview(messageLabel)
//
//        NSLayoutConstraint.activate([
//            messageImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
//            messageImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
//            messageImageView.heightAnchor.constraint(equalToConstant: 100), // Set the desired height
//
//            messageLabel.topAnchor.constraint(equalTo: messageImageView.bottomAnchor, constant: 8),
//            messageLabel.leadingAnchor.constraint(greaterThanOrEqualTo: contentView.leadingAnchor, constant: 16),
//            messageLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
//            messageLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
//            messageLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 300),
//        ])
//
//        messageLabel.setContentHuggingPriority(.required, for: .horizontal)
//    }
//
//    required init?(coder aDecoder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
//    func configure(with message: ChatMessage, currentUser: String, imgUrl: String) {
//        messageLabel.text = message.message
//        ImagesManager.setImage(url: imgUrl, image: messageImageView)
//
//        if currentUser == "admin" {
//            // Message is sent by the current user
//            messageLabel.textAlignment = .left
//        } else {
//            // Message is received from another user
//            messageLabel.textAlignment = .right
//        }
//    }
//}
