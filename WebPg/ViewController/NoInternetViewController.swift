//
//  NoInternetViewController.swift
//  PgFinal
//
//  Created by Amresh Subedi on 3/16/19.
//  Copyright © 2019 Amresh Subedi. All rights reserved.
//

import UIKit
import TransitionButton

class NoInternetViewController: UIViewController {

    
    @IBOutlet weak var tryButton: TransitionButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        tryButton.layer.cornerRadius = 20
    }
    @IBAction func tryAction(_ sender: Any) {
        if Connectivity.isConnectedToInternet{
            let appDelegate : AppDelegate = UIApplication.shared.delegate as! AppDelegate
            appDelegate.showmainView()
        }else{
            let appDelegate : AppDelegate = UIApplication.shared.delegate as! AppDelegate
            appDelegate.noInternet()
        }
    }
    
    @IBAction func connectAction(_ button: TransitionButton) {
        button.startAnimation()
        let qualityOfServiceClass = DispatchQoS.QoSClass.background
        let backgroundQueue = DispatchQueue.global(qos: qualityOfServiceClass)
        backgroundQueue.async(execute: {
            sleep(3) // 3: Do your networking task or background work here.
            DispatchQueue.main.async(execute: { () -> Void in
                button.stopAnimation(animationStyle: .expand, completion: {
                    if Connectivity.isConnectedToInternet{
                        let appDelegate : AppDelegate = UIApplication.shared.delegate as! AppDelegate
                        appDelegate.showmainView()
                    }else{
                        let appDelegate : AppDelegate = UIApplication.shared.delegate as! AppDelegate
                        appDelegate.noInternet()
                    }
                })
            })
        })
    }
    
    
}
