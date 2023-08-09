////
////  GroupGuestThemeBikeView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by roja on 2019/5/11.
////  Copyright © 2019 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//class GroupGuestThemeBikeView: GroupGuestThemeView {
//    class func create() -> GroupGuestThemeBikeView {
//        let _view: GroupGuestThemeBikeView = UINib(nibName: "GroupGuestThemeBikeView", bundle: nil).instantiate(withOwner: nil, options: nil)[0] as! GroupGuestThemeBikeView
//        return _view
//    }
//    
//    @IBOutlet weak private var mSkillItemView: LTGuestItemView!
//    @IBOutlet weak private var mHeightTextField: LTTextField!
//    @IBOutlet weak private var mWeightTextField: LTTextField!
//    @IBOutlet weak private var mRidingExCountLabel: UILabel!
//    @IBOutlet weak private var mRidingExTextView: UITextView!
//    @IBOutlet weak private var mRidingExPromptLabel: UILabel!
//    
//    private let mMsgMaxCount: Int = 770
//    
//    override func setData(guestModel: TourGuestViewModel) {
//        super.setData(guestModel: guestModel)
//        
//        if let _level: Int = guestModel.tempBikeData.level {
//            mSkillItemView.title = String(format: GroupGuestThemeViewText.themeLevel.text, _level.description)
//        } else {
//            mSkillItemView.title = nil
//        }
//        if let _height: Int = guestModel.tempBikeData.height {
//            mHeightTextField.text = _height.description
//        } else {
//            mHeightTextField.text = nil
//        }
//        if let _weight: Int = guestModel.tempBikeData.weight {
//            mWeightTextField.text = _weight.description
//        } else {
//            mWeightTextField.text = nil
//        }
//        if let _experience: String = guestModel.tempBikeData.experience, _experience.isEmpty == false {
//            mRidingExTextView.text = _experience
//            updateMsgCount()
//        } else {
//            mRidingExTextView.text = nil
//            updateMsgCount()
//        }
//    }
//    
//    override func addTarget() {
//        super.addTarget()
//        mSkillItemView.delegate = self
//        mHeightTextField.addTarget(self, action: #selector(onTextFieldEditingDidEndHandler(_:)), for: .editingDidEnd)
//        mWeightTextField.addTarget(self, action: #selector(onTextFieldEditingDidEndHandler(_:)), for: .editingDidEnd)
//        mHeightTextField.delegate = self
//        mWeightTextField.delegate = self
//        mRidingExTextView.delegate = self
//    }
//    
//    override func onTextFieldEditingDidEndHandler(_ sender: LTTextField) {
//        super.onTextFieldEditingDidEndHandler(sender)
//        
//        switch sender {
//        case mHeightTextField:
//            guestModel?.tempBikeData.height = Int(sender.text ?? "0")
//        case mWeightTextField:
//            guestModel?.tempBikeData.weight = Int(sender.text ?? "0")
//        default:
//            break
//        }
//    }
//    
//    override func onGuestItemViewHandler(_ sender: UIButton) {
//        super.onGuestItemViewHandler(sender)
//        
//        switch sender {
//        case mSkillItemView.button:
//            delegate?.groupGuestThemeView(bikeSkill: self)
//        default:
//            break
//        }
//    }
//    
//    override func validate() -> String? {
//        if let error: String = super.validate() {
//            return error
//        }
//        if mHeightTextField.text == nil || mHeightTextField.text == "" {
//            let _error: String = BasicText.height.text + Alert.MessageText.unFilled.text
//            mHeightTextField.error = _error
//            return _error
//        }
//        if mWeightTextField.text == nil || mWeightTextField.text == "" {
//            let _error: String = BasicText.weight.text + Alert.MessageText.unFilled.text
//            mWeightTextField.error = _error
//            return _error
//        }
//        if let height: String = mHeightTextField.text {
//            if Int(height) ?? 0 < 1 || Int(height) ?? 0 > 255 {
//                let _error: String = "身高限制1-255公分"
//                mHeightTextField.error = _error
//                return _error
//            }
//        }
//        
//        if let weight: String = mWeightTextField.text {
//            if Int(weight) ?? 0 < 1 || Int(weight) ?? 0 > 255 {
//                let _error: String = "體重限制1-255公斤"
//                mWeightTextField.error = _error
//                return _error
//            }
//        }
//        return nil
//    }
//    
//    private func updateMsgCount() {
//        mRidingExCountLabel.text = "\(mRidingExTextView.text.count)/\(mMsgMaxCount)"
//        mRidingExPromptLabel.isHidden = !mRidingExTextView.text.isEmpty
//    }
//}
//
//// MARK: - UITextViewDelegate
//
//extension GroupGuestThemeBikeView: UITextViewDelegate {
//    func textViewDidChange(_ textView: UITextView) {
//        delegate?.groupGuestThemeView(didEdit: self)
//        guestModel?.tempBikeData.experience = textView.text
//        updateMsgCount()
//    }
//    
//    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
//        if text.isContainsPhoneticCharacters() == false {
//            let _text: String = (textView.text as NSString).replacingCharacters(in: range, with: text)
//            if _text.count > mMsgMaxCount {
//                textView.text = String(_text.prefix(mMsgMaxCount))
//                guestModel?.tempBikeData.experience = textView.text
//                updateMsgCount()
//                delegate?.groupGuestThemeView(bikeRidingEx: self, msg: String(format: Alert.MessageText.onlyContent.text, mMsgMaxCount.description))
//                return false
//            }
//        }
//        return true
//    }
//}
//
//extension GroupGuestThemeBikeView: UITextFieldDelegate {
//    func textFieldDidBeginEditing(_ textField: UITextField) {
//        delegate?.groupGuestThemeView(didEdit: self)
//    }
//}
//
//extension GroupGuestThemeBikeView: LTGuestItemViewDelegate {
//    func ltGuestItemView(selectItem aItem: LTGuestItemView) {
//        delegate?.groupGuestThemeView(bikeSkill: self)
//    }
//}
