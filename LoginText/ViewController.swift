//
//  ViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2022/12/21.
//

import UIKit
import KeychainSwift

class ViewController: UIViewController, UITextFieldDelegate {
    @IBOutlet weak var mUserDefaultTextField: UITextField!
    @IBOutlet weak var mKeyChainTextField: UITextField!
    @IBOutlet weak var mSureButton: UIButton!
    @IBOutlet weak var mUserDefaultLabel: UILabel!
    @IBOutlet weak var mKeyChainLabel: UILabel!
    @IBOutlet weak var mCleanButton: UIButton!
    @IBOutlet weak var mReadButton: UIButton!
    @IBOutlet weak var mKeyChainButton: UIButton!
    @IBOutlet weak var mCleankeyChain: UIButton!
    @IBOutlet weak var mPassword: UITextField!
    @IBOutlet weak var mReadKeyForPassWordBtn: UIButton!
    
    let mUserDefault = UserDefaults()
    let mKeychain = KeychainSwift()
    let mKeyChainForPassword: KeychainSwift = KeychainSwift()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mUserDefaultTextField.delegate = self
        mKeyChainTextField.delegate = self
        mPassword.delegate = self
        mKeychain.synchronizable = true
        mKeyChainForPassword.synchronizable = true
        

        // Do any additional setup after loading the view.
    }

    @IBAction func onClickButton(_ sender: UIButton) {
        switch sender {
        case mSureButton:
            if mUserDefaultTextField.text != "" && mKeyChainTextField.text != "" {
                mUserDefaultLabel.text = mUserDefaultTextField.text ?? ""
                mKeyChainLabel.text = mKeyChainTextField.text ?? ""
                mUserDefault.setValue(mUserDefaultTextField.text ?? "", forKey: "UserDefault")
//                相同Apple ID 只要開啟 其他的裝置只要get 就可以抓到資料，但由於模擬器無法運作，暫時這樣
//                keychain.synchronizable = true
                mKeychain.set(mKeyChainTextField.text ?? "", forKey: "KeyChain")
            }
        case mCleanButton:
            mUserDefaultTextField.text = ""
            mKeyChainTextField.text = ""
            mUserDefaultLabel.text = ""
            mKeyChainLabel.text = ""
        case mReadButton:
            mUserDefaultLabel.text = mUserDefault.string(forKey: "UserDefault") ?? ""
            mKeyChainLabel.text = mKeychain.get("KeyChain") ?? ""
        case mKeyChainButton:
            mKeyChainForPassword.accessGroup = "WUQNUF29GU.com.liontravel.ios.consumer.dev"
            mKeyChainForPassword.set(mPassword.text ?? "", forKey: "groupForKeychain")
        case mReadKeyForPassWordBtn:
            mKeyChainLabel.text = mKeyChainForPassword.get("groupForKeychain") ?? ""
        case mCleankeyChain:
            print("我要清除keychain")
            mKeychain.delete("KeyChain")
            mKeychain.clear()
            mKeyChainForPassword.clear()
            mKeyChainLabel.text = ""
            mPassword.text = ""
        default:
            break
        }
        
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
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
