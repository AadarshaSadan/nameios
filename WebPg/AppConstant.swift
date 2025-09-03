//
//  AppConstant.swift
//  WebPg
//
//  Created by Amresh Subedi on 9/27/20.
//  Copyright © 2020 Amresh Subedi. All rights reserved.
//

import Foundation
import UIKit

enum AppConstant {
    enum Storyboard: String {
        case main     = "Main"
    }
}

protocol StoryboardInitializable {
    static var storyboardIdentifier: String { get }
}

extension StoryboardInitializable where Self: UIViewController {
    static var storyboardIdentifier: String {
        return String(describing: Self.self)
    }
    
    static func initialize(_ storyboard: AppConstant.Storyboard) -> Self {
        let storyboard = UIStoryboard(name: storyboard.rawValue, bundle: Bundle.main)
        return storyboard.instantiateViewController(withIdentifier: storyboardIdentifier) as! Self //swiftlint:disable:this force_cast
    }
}

extension UIViewController: StoryboardInitializable {}

