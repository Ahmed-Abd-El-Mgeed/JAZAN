//
//  HomeModel.swift
//  JAZAN
//
//  Created by Ahmed Abd El mged on 02/03/2024.
//


import Foundation

// MARK: - Welcome
struct HomeModel: Codable {
    let valid: Int?
    let message: String?
    let images, pdfs, videos: [Image]?
}

// MARK: - Image
struct Image: Codable {
    let title, description, img, file: String?
    let video, poster: String?
    let contentType: String?

    enum CodingKeys: String, CodingKey {
        case title, description, img, file, video, poster
        case contentType = "content_type"
    }
}
