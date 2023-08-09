//
//  MaterialSnackBarViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/29.
//參考。https://www.youtube.com/watch?v=ph10czP_nqc
//https://github.com/swifthublearning/How-to-use-Google-Snackbar-in-Swift-4-Xcode-9

import UIKit
import MaterialComponents//.MaterialSnackbar

class MaterialSnackBarViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }


     @IBAction func onClickMaterialSnackBarHandler(_ sender: UIButton) {
         let message = MDCSnackbarMessage()
         
         let action = MDCSnackbarMessageAction()
         let actionhandler = {() in
             let actionmessage = MDCSnackbarMessage()
             actionmessage.text = "Button Click Success"
             MDCSnackbarManager.show(actionmessage)
         }
         action.handler = actionhandler
         action.title = "Done"
         message.action = action
         
         message.text = "Welcome Swifthub IOS Tutorials"
         MDCSnackbarManager.show(message)
         
     }

}
