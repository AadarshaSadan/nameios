//
//  AppDelegate.swift
//  WebPg
//
//  Created by Amresh Subedi on 11/28/18.
//  Copyright © 2018 Amresh Subedi. All rights reserved.
//

import UIKit
import Firebase
import FirebaseMessaging
import UserNotifications

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    weak var screen: UIView? = nil
    var imageview: UIImageView?
    let gcmMessageIDKey = "gcm.message_id"
    let clientId = "com.googleusercontent.apps.203266537114-6qo6n8amft0uder6rbuc0sikdt1eaj60"
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        let dictionary = NSDictionary(object: "Mozilla/5.0 (Linux; Android 7.0; SM-G930V Build/NRD90M) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/59.0.3071.125 Mobile Safari/537.36", forKey: "UserAgent" as NSCopying)
        UserDefaults.standard.register(defaults: dictionary as! [String: Any])
        
        // Configure Google Sign-In
//        GIDSignIn.shared.configuration = GIDConfiguration(clientID: clientId)
        
        // Configure Firebase
        FirebaseApp.configure()
        registerUserNotification(application)
        
        // Screen capture notifications
        NotificationCenter.default.addObserver(self, selector: #selector(screenCapture), name: UIScreen.capturedDidChangeNotification, object: nil)
        NotificationCenter.default.addObserver(
            forName: UIApplication.userDidTakeScreenshotNotification,
            object: nil,
            queue: .main) { notification in
                self.window?.rootViewController?.showNormalAlert(for: "Please Stop Recording Screen")
                self.screenCapture()
        }
        
        // Load onboarding or main view
        if AppPreferences.appRunsForFirstTime {
            loadOnboard()
        } else {
            showmainView()
        }
        return true
    }
    
    // MARK: - AppDelegate instance
    class func shared() -> AppDelegate? {
        return UIApplication.shared.delegate as? AppDelegate
    }
    
    func applicationWillResignActive(_ application: UIApplication) {
        blurScreen()
    }
    
    func applicationDidBecomeActive(_ application: UIApplication) {
        removeBlurScreen()
    }
    
    func applicationDidEnterBackground(_ application: UIApplication) {
        let blankViewController = UIViewController()
        blankViewController.view.backgroundColor = .black
    }
    
    func applicationWillEnterForeground(_ application: UIApplication) {
        window?.rootViewController?.dismiss(animated: false)
    }
    
    func applicationWillTerminate(_ application: UIApplication) {
        // Save data if needed
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
    }
    
    func registerUserNotification(_ application: UIApplication) {
        if #available(iOS 10.0, *) {
            UNUserNotificationCenter.current().delegate = self
            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
            UNUserNotificationCenter.current().requestAuthorization(options: authOptions) { _, _ in }
            Messaging.messaging().delegate = self
        } else {
            let settings: UIUserNotificationSettings = UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            application.registerUserNotificationSettings(settings)
        }
        application.registerForRemoteNotifications()
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any]) {
        if let messageID = userInfo[gcmMessageIDKey] {
            print("Message ID: \(messageID)")
        }
        print(userInfo)
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        if let messageID = userInfo[gcmMessageIDKey] {
            print("Message ID: \(messageID)")
        }
        print(userInfo)
        completionHandler(.newData)
    }
    
    // Google Sign-In URL handling
//    @available(iOS 9.0, *)
//    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey: Any]) -> Bool {
//        return GIDSignIn.shared.handle(url)
//    }
}

extension AppDelegate {
    func showmainView() {
        let loginStory = UIStoryboard(name: "Main", bundle: nil)
        let vc = loginStory.instantiateViewController(withIdentifier: "ViewController") as! ViewController
        self.window?.rootViewController = vc
        self.window?.makeKeyAndVisible()
    }
    
    func noInternet() {
        let loginStory = UIStoryboard(name: "Main", bundle: nil)
        let vc = loginStory.instantiateViewController(withIdentifier: "NoInternetViewController") as! NoInternetViewController
        self.window?.rootViewController = vc
        self.window?.makeKeyAndVisible()
    }
    
    func loadOnboard() {
        let loginStory = UIStoryboard(name: "Main", bundle: nil)
        let vc = loginStory.instantiateViewController(withIdentifier: "OnboardViewController") as! OnboardViewController
        self.window?.rootViewController = vc
        self.window?.makeKeyAndVisible()
    }
    
    func blurScreen(style: UIBlurEffect.Style = .regular) {
        screen = UIScreen.main.snapshotView(afterScreenUpdates: false)
        let blurEffect = UIBlurEffect(style: style)
        let blurBackground = UIVisualEffectView(effect: blurEffect)
        screen?.addSubview(blurBackground)
        blurBackground.frame = screen?.frame ?? .zero
        window?.addSubview(screen!)
    }
    
    func removeBlurScreen() {
        screen?.removeFromSuperview()
    }
    
    @objc func screenCapture() {
        if #available(iOS 11.0, *) {
            let isCaptured = UIScreen.main.isCaptured
            if isCaptured {
                blurScreen()
                window?.rootViewController?.showNormalAlert(for: "Please Stop Recording Screen")
            } else {
                removeBlurScreen()
            }
        }
    }
}

@available(iOS 10, *)
extension AppDelegate: UNUserNotificationCenterDelegate {
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        let userInfo = notification.request.content.userInfo
        if let messageID = userInfo[gcmMessageIDKey] {
            print("Message ID: \(messageID)")
        }
        print(userInfo)
        completionHandler([.alert])
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        if let messageID = userInfo[gcmMessageIDKey] {
            print("Message ID: \(messageID)")
        }
        print(userInfo)
        completionHandler()
    }
}

extension AppDelegate: MessagingDelegate {
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        if let fcmToken = fcmToken {
            print("Firebase registration token: \(fcmToken)")
            let dataDict: [String: String] = ["token": fcmToken]
            NotificationCenter.default.post(name: Notification.Name("FCMToken"), object: nil, userInfo: dataDict)
        }
    }
    
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        print("Failed to register for push notifications: \(error.localizedDescription)")
    }
}

extension UIApplication {
    var handleBadge: Void {
        UIApplication.shared.applicationIconBadgeNumber += 1
    }
    
    var clearBadge: Void {
        if #available(iOS 10.0, *) {
            applicationIconBadgeNumber = 0
            let center = UNUserNotificationCenter.current()
            center.removeAllPendingNotificationRequests()
            center.removeAllDeliveredNotifications()
        } else {
            applicationIconBadgeNumber = 0
            cancelAllLocalNotifications()
        }
    }
}
