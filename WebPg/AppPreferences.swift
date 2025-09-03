//
//  Setting.swift
//
//
//  Created by sahijoshi on 4/7/17.
//  Copyright © 2017 D'One. All rights reserved.
//

import Foundation
enum UDkey: String {
  case Email = "Email"
  case UserID = "UserID"
  case Token = "Token"
  case FirstName = "FirstName"
  case LastName = "LastName"
  case Phone = "Phone"
  case BadgeNo = "BadgeNo"
  case WishList = "WishList"
  case Latitude = "latitude"
  case Longitude = "longitude"
    case subDomain = "subDomain"
}

class AppPreferences: NSObject {
    var userDefaults: UserDefaults?
    class var sharedInstance: AppPreferences {
        struct Singleton {
            static let instance = AppPreferences()
        }
        return Singleton.instance
    }
    
    
    override init() {
        userDefaults = UserDefaults.standard
        super.init()
    }
    
    
    func getFromUserdefaultsValueForKey(_ key:String) -> Any? {
        if let aUserDefault = AppPreferences.sharedInstance.userDefaults{
            if let aValue = aUserDefault.value(forKey: key){
                return aValue
            }
        }
        return nil
    }
    
    func setToUserDefaults(_ value: Any?, for key:String) {
        AppPreferences.sharedInstance.userDefaults?.set(value, forKey: key)
    }
    

    
    static var appRunsForFirstTime: Bool {
        get{
            if let data = AppPreferences.sharedInstance.getFromUserdefaultsValueForKey(Config.UserDefaultsKeys.appRunsFirstTime) as? Bool{
                return data
            }
            return true
        }
        set(newValue) {
            AppPreferences.sharedInstance.userDefaults?.set(newValue, forKey: Config.UserDefaultsKeys.appRunsFirstTime)
        }
    }
    
    class func saveSetting() {
        AppPreferences.sharedInstance.save()
    }
    
    func save() {
        AppPreferences.sharedInstance.userDefaults?.synchronize()
    }
}

