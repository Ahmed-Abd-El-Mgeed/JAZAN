//
//  HomeVC.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 02/03/2024.
//

import UIKit
import AVKit
import WebKit

class HomeVC: UIViewController {
    
    @IBOutlet weak var img1: UIImageView!
    
    
    @IBOutlet weak var img2: UIImageView!
    
    
    
    @IBOutlet weak var imgCollection: UICollectionView!
    @IBOutlet weak var pdfCollection: UICollectionView!
    @IBOutlet weak var vedioCollection: UICollectionView!
    
    
    @IBOutlet weak var lanBtn: UIButton!
    
    @IBOutlet weak var testLabel: UILabel!
    
    var imglist: [Image] = []
    var pdflist: [Image] = []
    var vediolist: [Image] = []
    
    let menuNIB                     = "HomeMenuCell"
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        if DefaultManager.getLanguage() == "ar" {
            if let image = UIImage(named: "UNK") {
                lanBtn.setImage(image, for: .normal)
            }
            
            imgCollection.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
            pdfCollection.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
            vedioCollection.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
            
            imgCollection.semanticContentAttribute = .forceLeftToRight
               pdfCollection.semanticContentAttribute = .forceLeftToRight
               vedioCollection.semanticContentAttribute = .forceLeftToRight

        }else{
            if let image = UIImage(named: "saudi-arabia-flag-icon") {
                lanBtn.setImage(image, for: .normal)
            }
          
            imgCollection.semanticContentAttribute = .forceRightToLeft
               pdfCollection.semanticContentAttribute = .forceRightToLeft
               vedioCollection.semanticContentAttribute = .forceRightToLeft
        }
        
        getData()
        img1.layer.borderColor = UIColor.black.cgColor
        img1.layer.cornerRadius = 10.0
        img1.layer.borderWidth = 1
        
        img2.layer.borderColor = UIColor.black.cgColor
        img2.layer.cornerRadius = 10.0
        img2.layer.borderWidth = 1
        
        setNIBs()
      
        
    }
 
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }
    
    
    
    func setNIBs(){
        
        imgCollection.register(UINib(nibName: menuNIB, bundle: nil), forCellWithReuseIdentifier: menuNIB)
        pdfCollection.register(UINib(nibName: menuNIB, bundle: nil), forCellWithReuseIdentifier: menuNIB)
        vedioCollection.register(UINib(nibName: menuNIB, bundle: nil), forCellWithReuseIdentifier: menuNIB)

    }
    
    
    func getData(){
        
        
        guard let userModel = DefaultManager.getUserDefault() else{
            return
        }
        
        guard let token = userModel.accessToken else{
            return
        }
   
        
        Helper.displayLoadingIndicator()
        AppAPI.HomeAPI(token: token) { [weak self] (result) in
            guard let self = self else { return }
            Helper.hideLoadindIndicator()
            
            switch result {
            case .failure(let error):
                print("getData failed with error: \(error)")
            case .success(let loginData):
                if loginData.valid == 1 {
                    guard let imgData = loginData.images else{
                        return
                    }
                    self.imglist = imgData
                    guard let pdfs = loginData.pdfs else{
                        return
                    }
                    self.pdflist = pdfs
                    guard let videos = loginData.videos else{
                        return
                    }
                    self.vediolist = videos
                    imgCollection.reloadData()
                    pdfCollection.reloadData()
                    vedioCollection.reloadData()

                }else{
                    AlertManager.showWrongAlert(alertMassege: loginData.message ?? "")
                }
                
            }
        }
    }
    
    
    func switchLanguage(to language: String, withAnimation animation: UIView.AnimationOptions) {
        DefaultManager.saveLanguageDefault(language: language)
        L102Language.setAppleLAnguageTo(lang: language)

        let story = UIStoryboard(name: "Main", bundle: nil)

        // Find the key window scene
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let newRootViewController = story.instantiateViewController(withIdentifier: "SplachVC") as? SplachVC,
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
    
    
    
    @IBAction func langAction(_ sender: Any) {
        
        if DefaultManager.getLanguage() == Config.English {
            self.switchLanguage(to: Config.Arablic, withAnimation: .transitionFlipFromRight)
        }else{
            self.switchLanguage(to: Config.English, withAnimation: .transitionFlipFromLeft)
        }
//        if DefaultManager.getLanguage() == Config.Arablic {
//            self.switchLanguage(to: Config.English, withAnimation: .transitionFlipFromLeft)
//
//        }
        
        
    }
    
    
    @IBAction func logAction(_ sender: Any) {
        let defaults = UserDefaults.standard
        let dictionary = defaults.dictionaryRepresentation()
        dictionary.keys.forEach { key in
            defaults.removeObject(forKey: key)
        }
        
        NavigationManager.toSplachVC(self)
    }
    


}





extension HomeVC: UICollectionViewDelegateFlowLayout, UICollectionViewDelegate, UICollectionViewDataSource {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch collectionView {
        case imgCollection:
            return imglist.count
        case pdfCollection:
            return pdflist.count
        case vedioCollection:
            return vediolist.count
        default: return 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
                
        switch collectionView {
        case imgCollection:
            let cell:HomeMenuCell = collectionView.dequeueReusableCell(withReuseIdentifier: menuNIB, for: indexPath) as! HomeMenuCell
            cell.tag = indexPath.row
            cell.shadowAndBorderForCell(cell: cell, radius: 10)
            if let image = imglist[indexPath.row].img {
                cell.seImage(url: image)
            }
            return cell
        case pdfCollection:
            let cell:HomeMenuCell = collectionView.dequeueReusableCell(withReuseIdentifier: menuNIB, for: indexPath) as! HomeMenuCell
            cell.tag = indexPath.row
            cell.shadowAndBorderForCell(cell: cell, radius: 10)
            if let image = imglist[indexPath.row].img {
                cell.seImage(url: image)
            }
            
            return cell
        case vedioCollection:
            let cell:HomeMenuCell = collectionView.dequeueReusableCell(withReuseIdentifier: menuNIB, for: indexPath) as! HomeMenuCell
            cell.tag = indexPath.row
            cell.shadowAndBorderForCell(cell: cell, radius: 10)
            if let image = imglist[indexPath.row].img {
                cell.seImage(url: image)
            }
            
            return cell
        default: return UICollectionViewCell()
        }

    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        switch collectionView {
        case imgCollection:
            let width = (view.frame.width / 2) - 16
            return CGSize(width: width, height: 150)
        case pdfCollection:
            let width = (view.frame.width / 1) - 16
            return CGSize(width: width, height: 150)
        case vedioCollection:
            let width = (view.frame.width / 2)
            return CGSize(width: width, height: 150)
        default: return CGSize.zero
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 4
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 14
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        switch collectionView {
        case imgCollection:
            return UIEdgeInsets(top: 20, left: 10, bottom: 10, right: 10)
        case pdfCollection:
            return UIEdgeInsets(top: 20, left: 10, bottom: 10, right: 10)
        case vedioCollection:
            return UIEdgeInsets(top: 20, left: 10, bottom: 10, right: 10)
        default: return UIEdgeInsets.zero
        }
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: 0, height: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        switch collectionView {
        case imgCollection:
            print("sliderCollection")
            NavigationManager.toNexVC(self, file: imglist[indexPath.row].img ?? "", type: "img")
        case pdfCollection:
            print("sliderCollection")
            NavigationManager.toNexVC(self, file: pdflist[indexPath.row].file ?? "", type: "pdf")
        case vedioCollection:
            print("sliderCollection")
            if  vediolist[indexPath.row].video?.lowercased().contains("youtube.com") == true {
                NavigationManager.toNexVC(self, file: vediolist[indexPath.row].video ?? "", type: "vedio")
            }else{
                playVideo(url: URL(string: "\(IMAGEURL)\(vediolist[indexPath.row].video ?? "")")!)
                print("xd")
            }
            
        default: return
        }
       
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
