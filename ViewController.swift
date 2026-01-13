//  ViewController.swift
//  Kingsprimetv
//
//  Created by Chijioke Nwachukwu on 2022-12-03.
//

import UIKit
import WebKit



class ViewController: UIViewController, WKNavigationDelegate {
    
    
    let wv = WKWebView(frame: UIScreen.main.bounds)
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let url =  NSURL(string: "https://www.kingsprimetv.com/app-ios") else { return }
        wv.navigationDelegate = self
        wv.load(NSURLRequest(url: url as URL) as URLRequest)
        view.addSubview(wv)
        
    }
    
    
    
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if navigationAction.navigationType == .linkActivated{
            if let newURL = navigationAction.request.url,
                let host = newURL.host , !host.hasPrefix("www.kingsprimetv.com")
                //  && UIApplication.shared.canOpenURL(newURL) &&
                //   UIApplication.shared.openURL(newURL)
            {
                
                
                
                // invoke player
                
                let secondViewController:AvPlayer = AvPlayer()
                
                
           //     secondViewController.newURL = urlValue!
                
                
                
                self.present(secondViewController, animated: true, completion: nil)
                
                
                
                //end of invoke player
                
                
                
                
                
                
                
                
                
                decisionHandler(.cancel)
            } else {
                print("Open it locally")
                decisionHandler(.allow)
            }
        } else {
            print("not a user click")
            decisionHandler(.allow)
        }
    }
}

