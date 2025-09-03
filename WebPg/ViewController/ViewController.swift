//
//  ViewController.swift
//  PgFinal
//
//  Created by Amresh Subedi on 3/16/19.
//  Copyright © 2019 Amresh Subedi. All rights reserved.
//

import UIKit
import WebKit
import SVProgressHUD
import Alamofire

class ViewController: UIViewController,WKNavigationDelegate,WKUIDelegate{
    
    @IBOutlet weak var webScreen: WKWebView!
    var webView: WKWebView!
    var hideStatusBar: Bool = false {
        didSet {
            setNeedsStatusBarAppearanceUpdate()
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        self.webScreen.scrollView.delegate = self
        webScreen.navigationDelegate = self
        webScreen.scrollView.bouncesZoom = false
        webScreen.isMultipleTouchEnabled = false
        webScreen.scrollView.isMultipleTouchEnabled = false
        
        guard let url = URL(string: "https://name.avyaas.com") else {return}
        var urlRequest = URLRequest(url: url)
        urlRequest.cachePolicy = .returnCacheDataElseLoad
        webScreen.load(urlRequest)
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = true
    }
    
    override var prefersStatusBarHidden: Bool {
        return hideStatusBar
    }
}

extension ViewController: UIScrollViewDelegate {
    func scrollViewWillBeginZooming(_ scrollView: UIScrollView, with view: UIView?) {
        scrollView.pinchGestureRecognizer?.isEnabled = false
    }
    
    func webView(_: WKWebView, didStartProvisionalNavigation _: WKNavigation!) {
        ProgressHud.showProgressHUD()
    }
    
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        ProgressHud.hideProgressHUD()
        //        let appDelegate : AppDelegate = UIApplication.shared.delegate as! AppDelegate
        //        appDelegate.noInternet()
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        ProgressHud.hideProgressHUD()
    }
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if navigationAction.navigationType == .linkActivated  {
            if let newURL = navigationAction.request.url,
                //                !host.hasPrefix("avyaas.com"),!host.hasPrefix("name.avyaas.com"),host.hasPrefix("us04web.zoom.us")
                let host = newURL.host,host.contains("zoom.us") &&
                UIApplication.shared.canOpenURL(newURL){
                let application = UIApplication.shared
                application.open(newURL)
                print(newURL.host ?? "zoom.us",newURL)
                print("Redirected to browser. No need to open it locally")
                decisionHandler(.cancel)
            }else{
//                if let newURl = navigationAction.request.url?.absoluteString,newURl.contains("https://name.avyaas.com/mbbs/test#all"){
//                    let controller = SelectExamViewController.initialize(.main)
//                    controller.modalPresentationStyle = .overFullScreen
//                    self.present(controller, animated: true, completion: nil)
//                }
                print(navigationAction.request.url?.absoluteString ?? "")
                print("Open it locally")
                decisionHandler(.allow)
            }
        }else{
            print(navigationAction.request.url?.absoluteString ?? "")
            print("not a user click")
            decisionHandler(.allow)
        }
        
    }
}

class ProgressHud: NSObject {
    class func showProgressHUD(){
        SVProgressHUD.show(withStatus: "Please Wait")
        // SVProgressHUD.show(UIImage(named: "Avyaas")!, status: "Please Wait")
        SVProgressHUD.setDefaultStyle(SVProgressHUDStyle.dark)
        SVProgressHUD.setForegroundColor (uicolorFromHex(rgbValue: 0xD8232C))
        SVProgressHUD.setBackgroundColor (UIColor.white)
        SVProgressHUD.setDefaultMaskType(SVProgressHUDMaskType.black)
        SVProgressHUD.setRingNoTextRadius(30)
        SVProgressHUD.setRingThickness(5)
        SVProgressHUD.setDefaultAnimationType(SVProgressHUDAnimationType.flat)
    }
    
    class func hideProgressHUD(){
        SVProgressHUD.dismiss()
    }
    
    static func uicolorFromHex(rgbValue:UInt32)->UIColor{
        let red = CGFloat((rgbValue & 0xFF0000) >> 16)/256.0
        let green = CGFloat((rgbValue & 0xFF00) >> 8)/256.0
        let blue = CGFloat(rgbValue & 0xFF)/256.0
        return UIColor(red:red, green:green, blue:blue, alpha:1.0)
    }
}


class Connectivity {
    class var isConnectedToInternet:Bool {
        return NetworkReachabilityManager()!.isReachable
    }
}
