////
////  PhoneCountryCodeCell.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by Emp-210204 on 2023/5/30.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//class LTPhoneCountryCodeCell: UITableViewCell {
//    @IBOutlet private weak var mCountryCodeLabel: UILabel!
//    @IBOutlet private weak var mCountryNameLabel: UILabel!
//    
//    override func awakeFromNib() {
//        super.awakeFromNib()
//    }
//
//    func setCountryData(_ aData: LTPhoneCountryDetailViewModel) {
//        mCountryNameLabel.text = "\(aData.cName)  (\(aData.eName))"
//        mCountryCodeLabel.text = aData.countryNum
//        mCountryNameLabel.textColor = .black
//        mCountryNameLabel.font = UIFont.systemFont(ofSize: 14.0)
//    }
//    
//    func setTitleRedColor() {
//        mCountryNameLabel.font = UIFont.boldSystemFont(ofSize: 14.0)
//        mCountryNameLabel.textColor = .strawberry
//    }
//}
