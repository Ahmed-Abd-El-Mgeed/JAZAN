//
//  Conectivity.swift
//  Ajeer
//
//  Created by Ahmed Abd El mged on 20/02/2024.
//


import Foundation
import Alamofire

class Connectivity {
    class var isConnectedToInternet:Bool {
        return NetworkReachabilityManager()?.isReachable ?? false
    }
}
