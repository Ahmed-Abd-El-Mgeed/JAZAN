//
//  AuthAPI.swift
//  Ajeer
//
//  Created by Ahmed Abd El mged on 19/02/2024.
//

import Foundation

import UIKit
import Alamofire
import SwiftyJSON
import UserNotifications


class AppAPI : NSObject {
    

    
    class func LoginMobileAPI(phone: String,password: String, completion: @escaping (Result<LoginModel, DataResponseError>) -> Void) {
        
        let url = URLManager.loginUrl
        print("url \(url)")


        let parameters = [
            "lang": DefaultManager.getLanguageDefault(),
            "phone": phone,
            "password": password
            
        ]
        print("Body \(parameters)")

        AF.request(url, method: .post, parameters: parameters, encoding: URLEncoding.default, headers: nil, interceptor: nil, requestModifier: nil).validate().responseDecodable(of: LoginModel.self) { (response) in
            switch response.result {
            case .failure(let error):
                print("LoginMobileAPI Failed")
                completion(Result.failure(DataResponseError.network))
                print(error)
            case .success(_):
                print("LoginMobileAPI Success loading is \(String(describing: response.value))")
                guard let value = response.value else {
                    completion(Result.failure(DataResponseError.decoding))
                    return
                }
                completion(Result.success(value))
            }
        }
    }
    

    
    class func contachAPI(user_id: Int, lang: String, token: String, tit: String, disc: String, file: URL, contact: String, completion: @escaping (Result<ContactModel, DataResponseError>) -> Void) {

        let url = URLManager.contactUs
        print("url \(url)")

        let parameters: [String: Any] = [
            "lang": lang,
            "user_id": user_id,
            "title": tit,
            "description": disc,
            "contact_type": contact
        ]

        print("Body \(parameters)\(token)")

        // Add your Bearer token here
        let headers: HTTPHeaders = ["Authorization": "Bearer \(token)" ]
        
        print("headers \(token)")

        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                if let data = "\(value)".data(using: .utf8) {
                    multipartFormData.append(data, withName: key)
                }
            }

            do {
                let fileData = try Data(contentsOf: file)
                multipartFormData.append(fileData, withName: "file", fileName: "filename", mimeType: "application/octet-stream")
            } catch {
                print("Failed to load file data: \(error)")
            }

        }, to: url, method: .post, headers: headers)
        .validate()
        .responseDecodable(of: ContactModel.self) { (response) in
            switch response.result {
            case .failure(let error):
                print("contachAPI Failed")
                completion(Result.failure(DataResponseError.network))
                print(error)
            case .success(_):
                print("contachAPI Success loading is \(String(describing: response.value))")
                guard let value = response.value else {
                    completion(Result.failure(DataResponseError.decoding))
                    return
                }
                completion(Result.success(value))
            }
        }
    }
    
    
   
    
    class func HomeAPI(token: String,completion: @escaping (Result<HomeModel, DataResponseError>) -> Void) {
        let url = URLManager.contents
        print("url \(url)")
        print("Body \(token)")

        // Add your Bearer token here
        let headers: HTTPHeaders = ["Authorization": "Bearer \(token)" ]

        AF.request(url, method: .get,encoding: URLEncoding.default, headers: headers, interceptor: nil, requestModifier: nil).validate().responseDecodable(of: HomeModel.self) { (response) in
            switch response.result {
            case .failure(let error):
                print("HomeAPI Failed")
                completion(Result.failure(DataResponseError.network))
                print(error)
            case .success(_):
                print("HomeAPI Success loading is \(String(describing: response.value))")
                guard let value = response.value else {
                    completion(Result.failure(DataResponseError.decoding))
                    return
                }
                completion(Result.success(value))
            }
        }
    }
    
    
    
    
}
