//
//  NextVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 02/03/2024.
//

import UIKit
import QuickLook
import AVKit
import WebKit


class NextVC: UIViewController, WKNavigationDelegate {
    
    
    var type: String?
    var file: String?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        // Assuming containerView is a UIView
        let containerView = UIView()
        // Customize containerView as needed

        // Set the title view
        self.navigationItem.titleView = containerView

        // Create a blank back button
        let backButton = UIBarButtonItem(title: NSLocalizedString("Back", comment: ""), style: .plain, target: nil, action: nil)
        
        if DefaultManager.getLanguage() == "ar" {
            backButton.setTitlePositionAdjustment(UIOffset(horizontal: -8, vertical: 0), for: .default)

        }else{
            backButton.setTitlePositionAdjustment(UIOffset(horizontal: 0, vertical: 0), for: .default)

        }

        // Set the back button's title to nil
        self.navigationController?.navigationBar.topItem?.backBarButtonItem = backButton
        
        
        if  file?.lowercased().contains("youtube.com") == true {
            if let file = file, let url = URL(string: "\(file)") {
                // Determine the data type
                if url.pathExtension.lowercased() == "png" || url.pathExtension.lowercased() == "jpg" || url.pathExtension.lowercased() == "jpeg" {
                    // Open image
                    displayImage(url: url)
                } else if url.pathExtension.lowercased() == "pdf" {
                    // Open PDF
                    openPDF(url: url)
                } else if url.pathExtension.lowercased() == "mp4" {
                    // Open video
                    playVideo(url: url)
                } else if url.host?.lowercased().contains("youtube.com") == true {
                    // Open YouTube video
                    playVideo(url: url)
                } else {
                    print("Unsupported file type\(url)")
                    print("Unsupported file type")
                }
            } else {
                // Handle the case where the URL is nil
                print("Invalid URL")
            }
        }else{
            if let file = file, let url = URL(string: "\(IMAGEURL)\(file)") {
                // Determine the data type
                if url.pathExtension.lowercased() == "png" || url.pathExtension.lowercased() == "jpg" || url.pathExtension.lowercased() == "jpeg" {
                    // Open image
                    displayImage(url: url)
                } else if url.pathExtension.lowercased() == "pdf" {
                    // Open PDF
                    openPDF(url: url)
                } else if url.pathExtension.lowercased() == "mp4" {
                    // Open video
                    playVideo(url: url)
                } else if url.host?.lowercased().contains("youtube.com") == true {
                    // Open YouTube video
                    playVideo(url: url)
                } else {
                    print("Unsupported file type\(url)")
                    print("Unsupported file type")
                }
            } else {
                // Handle the case where the URL is nil
                print("Invalid URL")
            }
        }
        
        
        
    }
    
    func displayImage(url: URL) {
        let imageView = UIImageView(frame: view.bounds)
        imageView.contentMode = .scaleAspectFit
        view.addSubview(imageView)
        
        // Load and display the image
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                DispatchQueue.main.async {
                    imageView.image = UIImage(data: data)
                }
            }
        }.resume()
    }
    
    
    func openPDF(url: URL) {
        let webView = WKWebView(frame: view.bounds)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(webView)
        let request = URLRequest(url: url)
        webView.load(request)
    }
    

    
    func playVideo(url: URL) {
        if url.host?.lowercased().contains("youtube.com") == true {
            let videoId = url.queryParameters?["v"]
            if let videoId = videoId {
                let youtubeURL = URL(string: "https://www.youtube.com/embed/\(videoId)")!
                let webView = WKWebView(frame: view.bounds)
                webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                view.addSubview(webView)
                let youtubeRequest = URLRequest(url: youtubeURL)
                webView.load(youtubeRequest)
            } else {
                print("Invalid YouTube URL")
            }
        } else if url.pathExtension.lowercased() == "mp4" {
            // Open video
            let player = AVPlayer(url: url)
            let playerViewController = AVPlayerViewController()
            playerViewController.player = player
            
            present(playerViewController, animated: true) {
                playerViewController.player?.play()
            }
        } else {
            // Handle other types or show an error
            print("Unsupported file type Data")
        }
    }
    
    
}


extension NextVC: QLPreviewControllerDataSource {
    func numberOfPreviewItems(in controller: QLPreviewController) -> Int {
        return 1
    }
    
    func previewController(_ controller: QLPreviewController, previewItemAt index: Int) -> QLPreviewItem {
        if let file = file, let url = URL(string: "\(IMAGEURL)\(file)"), url.pathExtension.lowercased() == "pdf" {
            print("SSSSSPDF\(url)")
            return url as QLPreviewItem
        } else {
            // Return a default URL or handle the error appropriately
            return NSURL(fileURLWithPath: "path_to_default_pdf_file") as QLPreviewItem
        }
    }
}





extension URL {
    var queryParameters: [String: String]? {
        guard let components = URLComponents(url: self, resolvingAgainstBaseURL: true),
              let queryItems = components.queryItems else {
            return nil
        }
        
        var parameters = [String: String]()
        for item in queryItems {
            parameters[item.name] = item.value
        }
        return parameters
    }
}










