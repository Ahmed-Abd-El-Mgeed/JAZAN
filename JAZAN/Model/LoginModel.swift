//
//  LoginModel.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 29/02/2024.
//

import Foundation

//// MARK: - Welcome
//struct LoginModel: Codable {
//    let valid: Int?
//    let chat_id: Int?
//    let message, accessToken: String?
//    let userID: Int?
//    let username, phone, email, userLang: String?
//
//    enum CodingKeys: String, CodingKey {
//        case valid, message , chat_id
//        case accessToken = "access_token"
//        case userID = "user_id"
//        case username, phone, email
//        case userLang = "user_lang"
//        case chat_id
//    }
//}


struct LoginModel: Codable {
    let valid: Int?
    let message, accessToken: String?
    let userID: Int?
    let username, phone, email, userLang: String?
    let chatID: Int?

    enum CodingKeys: String, CodingKey {
        case valid, message
        case accessToken = "access_token"
        case userID = "user_id"
        case username, phone, email
        case userLang = "user_lang"
        case chatID = "chat_id"
    }
}


struct ContactModel: Codable {
    let valid: Int?
    let message: String?
    //let message: [String]?
}
