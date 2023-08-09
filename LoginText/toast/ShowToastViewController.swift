//
//  ShowToastViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/23.
//
//參考。慢慢展現 https://www.youtube.com/watch?v=SxBP271AuWI

import UIKit

class ShowToastViewController: UIViewController {
    @IBOutlet weak private var mToastItemView: ToastItemView!
    private var mTimer: Timer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mToastItemView.alpha = 0
        

        // Do any additional setup after loading the view.
    }
    
    @IBAction func onClickCloseButton(_ sender: UIButton) {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 1, options: .curveEaseOut, animations: {
            self.mToastItemView.transform = CGAffineTransform(translationX: 0, y: self.mToastItemView.frame.height)
            self.mToastItemView.alpha = 0
        })
    }
    @IBAction func showToastHandler(_ sender: UIButton) {
        showToast()
        print("點擊showToast")
    }
    
    private func onTimerRepeatHandler(_ timer: Timer) {
        UIView.animate(withDuration: 0.7, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 1, options: .curveEaseOut, animations: {
            self.mToastItemView.transform = CGAffineTransform(translationX: 0, y: self.mToastItemView.frame.height)
            self.mToastItemView.alpha = 0
        })
    }
    
    private func showToast() {
        mTimer?.invalidate()
        mTimer = nil
        
        // 漸漸展現的Toast
        let toastItemView: ToastItemView = ToastItemView()
        toastItemView.frame = CGRect(x: 0, y: 90, width: self.view.frame.width, height: 56)
        toastItemView.layer.cornerRadius = 10
        self.view.addSubview(toastItemView)
//        self.mToastItemView.transform = CGAffineTransform(translationX: 0, y: 0)
        UIView.animate(withDuration: 5.0, animations: { toastItemView.alpha = 0 })
        {
            (_) in toastItemView.removeFromSuperview()
        }
        
        
        // 動畫由下往上展現的Toast
        UIView.animate(withDuration: 0.7, delay: 0, usingSpringWithDamping: 1, initialSpringVelocity: 0, options: .curveEaseOut, animations: {
            self.mToastItemView.transform = CGAffineTransform(translationX: 0, y: 0)
            self.mToastItemView.alpha = 1
        })
        
        
//        self.mTimer = Timer.scheduledTimer(withTimeInterval: 5.0, repeats: true, block: self.onTimerRepeatHandler)
        DispatchQueue.main.async {
            self.mTimer = Timer.scheduledTimer(withTimeInterval: 5.0, repeats: true, block: self.onTimerRepeatHandler)
        }
        
    }


}
