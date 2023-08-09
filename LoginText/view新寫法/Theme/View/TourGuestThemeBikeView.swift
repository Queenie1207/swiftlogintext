////
////  TourGuestThemeBikeView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by 譚舒媛 on 2023/5/23.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import Foundation
//import UIKit
////import UITextView_Placeholder
//protocol TourGuestThemeBikeViewDelegate: AnyObject {
//    func tourGuestThemeBikeView(didClick view: TourGuestThemeBikeView, type: TextFieldType)
//}
//
//class TourGuestThemeBikeView: BaseXibView {
//    @IBOutlet weak private var mLTTitleGradientView: LTTitleGradientContentView!
//    @IBOutlet weak private var mHeightTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mWeightTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mBikeTypeTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mClothSizeTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mLevelTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mBikeExperienceTextView: UITextView!
//    @IBOutlet weak private var mTextCountLabel: UILabel!
//    @IBOutlet weak private var mLimitCountLabel: UILabel!
//    @IBOutlet weak private var mClothSizeInfoButton: UIButton!
//    weak var delegate: TourGuestThemeBikeViewDelegate?
//    private var mViewModel: TourGuestViewModel!
//    
//    var themeTitle: String = "自行車資料" {
//        didSet {
//            mLTTitleGradientView.title = themeTitle
//            mLTTitleGradientView.hiddenSubTitle = true
//        }
//    }
//    
//    func setData(guestModel: TourGuestViewModel) {
//        mViewModel = guestModel
//        // 目前先以身高體重騎車經驗為主
////        if let _level: Int = guestModel.tempBikeData.level {
////            mLevelTextFeild.title = String(format: GroupGuestThemeViewText.themeLevel.text, _level.description)
////        }
//        
//        if let _height: Int = guestModel.tempBikeData.height {
//            mHeightTextFeild.text = _height.description
//        }
//        if let _weight: Int = guestModel.tempBikeData.weight {
//            mWeightTextFeild.text = _weight.description
//        }
//        if let _experience: String = guestModel.tempBikeData.experience, _experience.isEmpty == false {
//            mBikeExperienceTextView.text = _experience
//            updateMsgCount()
//        }
//    }
//    
//    func validate() -> Bool /* String? */ {
//        guard let _heightText: String = mHeightTextFeild.text, !_heightText.isEmpty else {
//            mHeightTextFeild.error = "此欄位必填"
//            return false
//        }
//        guard let _weightText: String = mWeightTextFeild.text, !_weightText.isEmpty else {
//            mWeightTextFeild.error = "此欄位必填"
//            return false
//        }
//        if checkTextField(mHeightTextFeild) == false {
//            return false
//        }
//        if checkTextField(mWeightTextFeild) == false {
//            return false
//        }
//        mViewModel.tempBikeData.height = Int(_heightText)
//        mViewModel.tempBikeData.weight = Int(_weightText)
//        mViewModel.tempBikeData.experience = mBikeExperienceTextView.text
//        return true
//    }
//    
//    private func checkTextField(_ textField: UITextField) -> Bool {
//        switch textField {
//        case mHeightTextFeild:
//            if let height: Int = Int(textField.text ?? ""), height < 1 || height > 255 {
//                mHeightTextFeild.error = "身高限制1-255公分"
//                return false
//            }
//        case mWeightTextFeild:
//            if let weight: Int = Int(textField.text ?? ""), weight < 1 || weight > 255 {
//                mWeightTextFeild.error = "體重限制1-255公斤"
//                return false
//            }
//        default:
//            break
//        }
//        return true
//    }
//    
//    private func updateMsgCount() {
//        mTextCountLabel.text = "\(mBikeExperienceTextView.text.count)/ 770"
//        mTextCountLabel.isHidden = mBikeExperienceTextView.text.isEmpty
//    }
//    
//    @IBAction func onEditingChangeHandler(_ sender: UITextField) {
//        if let _textField: LTFloatTitleTextField = sender as? LTFloatTitleTextField {
//            _textField.error = nil
//            let _ = checkTextField(_textField)
//        }
//    }
//}
//
//extension TourGuestThemeBikeView: UITextViewDelegate {
//    func textViewDidChange(_ textView: UITextView) {
//        updateMsgCount()
//    }
//    
//    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
//        if text.isContainsPhoneticCharacters() == false {
//            let _text: String = (textView.text as NSString).replacingCharacters(in: range, with: text)
//            if _text.count > 770 {
//                textView.text = String(_text.prefix(770))
//                updateMsgCount()
//                mLimitCountLabel.isHidden = false
//                return false
//            } else {
//                mLimitCountLabel.isHidden = true
//            }
//        }
//        return true
//    }
//    
//}
//
// extension TourGuestThemeBikeView: UITextFieldDelegate {
//    func textFieldDidEndEditing(_ textField: UITextField) {
//        if let _textField: LTFloatTitleTextField = textField as? LTFloatTitleTextField {
//            switch _textField {
//            case mBikeTypeTextFeild:
//                delegate?.tourGuestThemeBikeView(didClick: self, type: .bikeType)
//            case mClothSizeTextFeild:
//                delegate?.tourGuestThemeBikeView(didClick: self, type: .bikeClothSize)
//            case mLevelTextFeild:
//                delegate?.tourGuestThemeBikeView(didClick: self, type: .bikeLevel)
//            default:
//                break
//            }
//        }
//    }
// }
