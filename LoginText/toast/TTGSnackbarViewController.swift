//
//  TTGSnackbarViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/29.
//參考。https://github.com/zekunyan/TTGSnackbar

import UIKit
import TTGSnackbar

class TTGSnackbarViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        TTGSnackbar.snackbarDefaultFrame = CGRect(x: 0, y: 0, width: 30, height: 100)
        TTGSnackbar.snackbarMinHeight = 56
        // Do any additional setup after loading the view.
    }

    @IBAction func clickTTGSnackBarHandler(_ sender: UIButton) {
        let snackbar = TTGSnackbar(message: "Hello!!", duration: .long)
        snackbar.leftMargin = 0
        snackbar.rightMargin = 0
        snackbar.contentInset = UIEdgeInsets.init(top: 0, left: 20, bottom: 0, right: 20)
        snackbar.messageContentInset = UIEdgeInsets.init(top: 10, left: 0, bottom: 10, right: 0)
        snackbar.messageTextFont = UIFont.boldSystemFont(ofSize: 20.0)
        snackbar.backgroundColor = .greyishBrown8
        snackbar.bottomMargin = 50.0
        snackbar.show()
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
