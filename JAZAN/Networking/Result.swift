//
//  Result.swift
//  Ajeer
//
//  Created by Ahmed Abd El mged on 19/02/2024.
//

import Foundation


//Thats cases of api result
enum Result<T, U: Error> {
  case success(T)
  case failure(U)
}
