//
//  DefaultManger.swift
//  Ajeer
//
//  Created by Ahmed Abd El mged on 16/02/2024.
//

import Foundation


class DefaultManager {
    
    
    //User object defualts
    static func saveUserDefault(user: LoginModel) {
        
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: Config.userDefault)
            UserDefaults.standard.synchronize()
        }
    }
    
    static func getUserDefault() -> LoginModel? {
        
        var user: LoginModel?
        if let userData = UserDefaults.standard.data(forKey: Config.userDefault),
            let userDefault = try? JSONDecoder().decode(LoginModel.self, from: userData) {
            
            user = userDefault
        }
        return user
    }
    
     
    //Language defaults
    static func saveLanguageDefault(language: String) {
        let userdef = UserDefaults.standard
        userdef.set(language , forKey: Config.languageDefault)
        userdef.synchronize()
    }
    
    
    static func getLanguage() -> String? {
        var language: String? = nil
        if let lang = UserDefaults.standard.string(forKey: Config.languageDefault) {
            language = lang
        }
        return language
    }
    
    static func getLanguageDefault() -> String {
        var lang: String = Config.English
        if let language = getLanguage(){
            if language.isEmpty{
                lang = Config.English
            }else{
                lang = language
            }
        }else{
            let deviceLang = Locale.current.languageCode
            if (deviceLang?.isEmpty)! || deviceLang == nil {
                lang = Config.English
            }else{
                lang = deviceLang!
            }
        }
        return lang
    }
    
    
    
    
    //token defaults
    static func saveTokenDefault(token: String) {
        UserDefaults.standard.set(token , forKey: Config.tokenDefault)
    }
    
    public static func getUserToken() -> String? {
        
        var token: String? = nil
        if let tok = UserDefaults.standard.string(forKey: Config.tokenDefault) {
            token = tok
        }
        return token
    }
    
    
    //UserType defaults
    static func saveUserTypeDefaultnDefault(token: String) {
        UserDefaults.standard.set(token , forKey: Config.UserTypeDefault)
    }
    
    public static func getUserTypeDefault() -> String? {
        
        var token: String? = nil
        if let tok = UserDefaults.standard.string(forKey: Config.UserTypeDefault) {
            token = tok
        }
        return token
    }
    
    
    
    
}
