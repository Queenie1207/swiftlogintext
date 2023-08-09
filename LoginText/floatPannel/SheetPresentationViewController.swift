//
//  SheetPresentationViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/23.
//
// 參考。https://www.youtube.com/watch?v=oJU4RvZcxWo
// https://www.youtube.com/watch?v=zPKeaKHr8T0&t=205s

// 客製化sheet高度 https://www.youtube.com/watch?v=VlBhw7VW-iY // 但目前只有ios16才可使用
//https://medium.com/%E5%BD%BC%E5%BE%97%E6%BD%98%E7%9A%84-swift-ios-app-%E9%96%8B%E7%99%BC%E5%95%8F%E9%A1%8C%E8%A7%A3%E7%AD%94%E9%9B%86/ios-15-%E7%8C%B6%E6%8A%B1%E7%90%B5%E7%90%B6%E5%8D%8A%E9%81%AE%E9%9D%A2-%E9%A1%AF%E7%A4%BA%E4%B8%80%E5%8D%8A%E7%9A%84-sheet-%E7%95%AB%E9%9D%A2-b13448a76cb0

import UIKit

class SheetPresentationViewController: UIViewController {

    @IBOutlet weak private var mButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    @IBAction func showPresentationHandler(_ sender: UIButton) {
        let _vc: FloatingPannelItemViewController = FloatingPannelItemViewController()
        if let sheet = _vc.sheetPresentationController {
            if #available(iOS 16.0, *) {
                sheet.detents = [.custom(resolver: {context in 100}), .medium(), .large()] // 作業系統需為16.0以上
                // 可以自訂畫面最大高度幾％的位置 context.maximumDetentValue * 0.8
            } else {
                sheet.detents = [.medium(), .large()]
            }
            sheet.prefersScrollingExpandsWhenScrolledToEdge = false // 讓一半高度裡的 scroll view 捲動的
            sheet.prefersGrabberVisible = true // 顯示下拉的灰色長條在頂部 & IG 新增 po 文列表
            sheet.preferredCornerRadius = 24
            sheet.largestUndimmedDetentIdentifier = .medium // 畫面高度超過 medium 時,無法操作前一頁
        }
        self.present(_vc, animated: true, completion: nil)
    }
}
