//
//  WKWebView+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import WebKit

extension WKWebView {

    /// load HTML String same font like the UIWebview
    ///
    //// - Parameters:
    ///   - content: HTML content which we need to load in the webview.
    ///   - baseURL: Content base url. It is optional.
    func loadHTMLStringWithMagic(content: String, baseURL: URL?) {
//        <meta name = "viewport" content = "user-scalable=no, width=device-width">
        let headerString = "<meta name = 'viewport' content = 'user-scalable=no, width=device-width'>"
//        let headerString = "<header><meta name='viewport' content='width=device-width, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0, user-scalable=no'></header>"
        loadHTMLString(headerString + content, baseURL: baseURL)
    }
    
    
    // 可以跑出資料的辦法
    
//    private func loadData() {
//        mWebView.uiDelegate = self
//        mWebView.navigationDelegate = self
//        /// 211201 kuo #13376 傻眼.... 只能先用這個蠢方法解決圖片跑版問題....
//        mContent = mContent.replace(target: "height:100%", withString: "")
//        let headerString: String = "<header><meta name='viewport' content='width=device-width, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0, user-scalable=no'><style>img{max-width:100%}</style></header>"
//        let headerDOCTYPEString:String = "<!DOCTYPE html>\(headerString)\(mContent ?? "")</html>"
////        mWebView.loadHTMLString(headerString + mContent, baseURL: nil)
//        mWebView.loadHTMLString(headerDOCTYPEString, baseURL: nil)
//
//    }
//
//    // WKNavigationDelegate
//    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
//        let js: String = "document.body.scrollHeight"
//        self.mWebContentViewHeightConstraint.constant = webView.scrollView.contentSize.height
//        self.delegate?.tourFeaturesView(contentWebView: self)
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: {
//            webView.evaluateJavaScript(
//                js,completionHandler: { (height, error) in
//                    let _height: CGFloat = height as? CGFloat ?? 1000.0
//                    print("_height \(_height)")
//                    self.delegate?.tourFeaturesView(contentWebView: self)
//                    webView.scrollView.isScrollEnabled = false
//                    self.mWebContentViewHeightConstraint.constant = _height > self.mWebContentViewHeightConstraint.constant ? _height : self.mWebContentViewHeightConstraint.constant
//                    print("mWebContentViewHeightConstraint.constant \(self.mWebContentViewHeightConstraint.constant)")
//                }
//            )
//        })
//    }
    
}
