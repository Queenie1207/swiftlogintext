//
//  KeychainGroup.swift
//  LoginText
//
//  Created by 譚舒媛 on 2022/12/29.
//

import UIKit
import Security

class KeychainGroup: UIViewController {
    @IBOutlet weak var keychainLabel: UILabel!
    @IBOutlet weak var mSureButton: UIButton!
    var accessGroup: String = "WUQNUF29GU.com.liontravel.ios.consumer.dev"
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func clickSureButton(_ sender: UIButton) {
        print("點擊確認")
        keychainLabel.text = getKeychainGroup(key: "groupForKeychain") ?? ""
    }
    
    private func getKeychainGroup(key: String, isSynchronizable: Bool = false) -> String? {
        let query: CFDictionary = [kSecClass: kSecClassGenericPassword,
                                   kSecAttrAccount: key,
                                   kSecReturnData: true,
                                   kSecAttrSynchronizable: isSynchronizable,
                                   kSecAttrAccessGroup: accessGroup] as CFDictionary
        var retrivedData: AnyObject? = nil
        let status: OSStatus = SecItemCopyMatching(query, &retrivedData)
        print("getKeychain status\(status)")
        
        if let data = retrivedData as? Data {
            print("getKeychain 輸出結果\(String(data: data, encoding: String.Encoding.utf8))")
            return String(data: data, encoding: String.Encoding.utf8)
        }
        return ""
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
