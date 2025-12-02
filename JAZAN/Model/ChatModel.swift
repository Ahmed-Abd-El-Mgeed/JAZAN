//
//  ChatModel.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 01/03/2024.
//

import Foundation

// MARK: - Welcome
struct ChatResponseModel: Codable {
    let valid: Int?
    let messages: [ChatMessage]?
}

// MARK: - Message
struct ChatMessage: Codable {
    let message: String?
    let file: String?
    let senderName, userType, createdAt: String?

    enum CodingKeys: String, CodingKey {
        case message, file
        case senderName = "sender_name"
        case userType = "user_type"
        case createdAt = "created_at"
    }
}
