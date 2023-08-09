////
////  GroupGuestThemeSkiView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by roja on 2019/5/11.
////  Copyright © 2019 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//class GroupGuestThemeSkiView: GroupGuestThemeView {
//    class func create() -> GroupGuestThemeSkiView {
//        let _view: GroupGuestThemeSkiView = UINib(nibName: "GroupGuestThemeSkiView", bundle: nil).instantiate(withOwner: nil, options: nil)[0] as! GroupGuestThemeSkiView
//        return _view
//    }
//    
//    @IBOutlet weak private var mActivityItemView: LTGuestItemView!
//    @IBOutlet weak private var mLevelItemView: LTGuestItemView!
//    @IBOutlet weak private var mHeightTextField: LTTextField!
//    @IBOutlet weak private var mWeightTextField: LTTextField!
//    @IBOutlet weak private var mLengthTextField: LTTextField!
//    @IBOutlet weak private var mSnowPantsButton: UIButton!
//    @IBOutlet weak private var mSnowSelfButton: UIButton!
//    @IBOutlet weak private var mTicketButton: UIButton!
//    @IBOutlet weak private var mJoinSkiButton: UIButton!
//    
//    override func setData(guestModel: TourGuestViewModel) {
//        super.setData(guestModel: guestModel)
//        
//        if let _activity: Int = guestModel.tempSkiData.activity {
//            switch _activity {
//            case 1:
//                mActivityItemView.title = BasicText.activity.text + " - " + BasicText.ski.text
//            case 2:
//                mActivityItemView.title = BasicText.activity.text + " - " + BasicText.snowboard.text
//            case 3:
//                mActivityItemView.title = BasicText.activity.text + " - " + BasicText.noSki.text
//            default:
//                mActivityItemView.title = nil
//            }
//        } else {
//            mActivityItemView.title = nil
//        }
//        if let _level: Int = guestModel.tempSkiData.level {
//            mLevelItemView.title = String(format: GroupGuestThemeViewText.skiLevel.text, _level.description)
//        } else {
//            mLevelItemView.title = nil
//        }
//        if let _height: Int = guestModel.tempSkiData.height {
//            mHeightTextField.text = _height.description
//        } else {
//            mHeightTextField.text = nil
//        }
//        if let _weight: Int = guestModel.tempSkiData.weight {
//            mWeightTextField.text = _weight.description
//        } else {
//            mWeightTextField.text = nil
//        }
//        if let _feetLength: Double = guestModel.tempSkiData.feetLength {
//            mLengthTextField.text = Int(_feetLength).description
//        } else {
//            mLengthTextField.text = nil
//        }
//        mSnowPantsButton.isSelected = guestModel.tempSkiData.isSnowPants ?? false
//        mSnowSelfButton.isSelected = guestModel.tempSkiData.isSnowSelf ?? false
//        mTicketButton.isSelected = guestModel.tempSkiData.isTicket ?? false
//        mJoinSkiButton.isSelected = guestModel.tempSkiData.isJoinSki ?? false
//        updateBtn()
//    }
//    
//    private func updateBtn() {
//        if mSnowPantsButton.isSelected {
//            mSnowPantsButton.backgroundColor = UIColor.red255
//        }
//        if mSnowSelfButton.isSelected {
//            mSnowSelfButton.backgroundColor = UIColor.red255
//        }
//        if mTicketButton.isSelected {
//            mTicketButton.backgroundColor = UIColor.red255
//        }
//        if mJoinSkiButton.isSelected {
//            mJoinSkiButton.backgroundColor = UIColor.red255
//        }
//    }
//    
//    override func addTarget() {
//        super.addTarget()
//        mActivityItemView.delegate = self
//        mLevelItemView.delegate = self
//        mHeightTextField.addTarget(self, action: #selector(onTextFieldEditingDidEndHandler(_:)), for: .editingDidEnd)
//        mWeightTextField.addTarget(self, action: #selector(onTextFieldEditingDidEndHandler(_:)), for: .editingDidEnd)
//        mLengthTextField.addTarget(self, action: #selector(onTextFieldEditingDidEndHandler(_:)), for: .editingDidEnd)
//        mSnowPantsButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//        mSnowSelfButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//        mTicketButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//        mJoinSkiButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//        mHeightTextField.delegate = self
//        mWeightTextField.delegate = self
//        mLengthTextField.delegate = self
//    }
//    
//    override func onTextFieldEditingDidEndHandler(_ sender: LTTextField) {
//        super.onTextFieldEditingDidEndHandler(sender)
//        
//        switch sender {
//        case mHeightTextField:
//            guestModel?.tempSkiData.height = Int(sender.text ?? "0")
//        case mWeightTextField:
//            guestModel?.tempSkiData.weight = Int(sender.text ?? "0")
//        case mLengthTextField:
//            guestModel?.tempSkiData.feetLength = Double(sender.text ?? "0")
//        default:
//            break
//        }
//    }
//    
//    override func onGuestItemViewHandler(_ sender: UIButton) {
//        super.onGuestItemViewHandler(sender)
//        
//        switch sender {
//        case mActivityItemView.button:
//            delegate?.groupGuestThemeView(skiActivity: self)
//        case mLevelItemView.button:
//            delegate?.groupGuestThemeView(skiLevel: self)
//        default:
//            break
//        }
//    }
//    
//    override func validate() -> String? {
//        if let error: String = super.validate() {
//            return error
//        }
//        if mActivityItemView.title == nil {
//            let _error: String = BasicText.activity.text + Alert.MessageText.unselected.text
//            return _error
//        }
//        if mLevelItemView.title == nil {
//            let _error: String = GroupGuestThemeViewText.itemLevel.text + Alert.MessageText.unselected.text
//            return _error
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
//        if mLengthTextField.text == nil || mLengthTextField.text == "" {
//            let _error: String = GroupGuestThemeViewText.footLength.text + Alert.MessageText.unFilled.text
//            mLengthTextField.error = _error
//            return _error
//        }
//        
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
//        
//        if let lenght: String = mLengthTextField.text {
//            if Float(lenght) ?? 0 < 0.1 || Float(lenght) ?? 0 > 99.9 {
//                let _error: String = "腳掌長限制0.1-99.9公分"
//                mLengthTextField.error = _error
//                return _error
//            }
//        }
//        return nil
//    }
//    
//    @objc private func onOtherButtonHandler(_ sender: UIButton) {
//        sender.isSelected = !sender.isSelected
//        delegate?.groupGuestThemeView(didEdit: self)
//        if sender.isSelected == false {
//            sender.backgroundColor = UIColor.vacBackground
//            sender.setTitleColor(UIColor.black.withAlphaComponent(0.87), for: UIControl.State.normal)
//        } else {
//            sender.backgroundColor = UIColor.red255
//            sender.setTitleColor(UIColor.white, for: UIControl.State.normal)
//        }
//        switch sender {
//        case mSnowPantsButton:
//            guestModel?.tempSkiData.isSnowPants = sender.isSelected
//        case mSnowSelfButton:
//            guestModel?.tempSkiData.isSnowSelf = sender.isSelected
//        case mTicketButton:
//            guestModel?.tempSkiData.isTicket = sender.isSelected
//        case mJoinSkiButton:
//            guestModel?.tempSkiData.isJoinSki = sender.isSelected
//        default:
//            break
//        }
//    }
//}
//
//extension GroupGuestThemeSkiView: UITextFieldDelegate {
//    func textFieldDidBeginEditing(_ textField: UITextField) {
//        delegate?.groupGuestThemeView(didEdit: self)
//    }
//}
//
//extension GroupGuestThemeSkiView: LTGuestItemViewDelegate {
//    func ltGuestItemView(selectItem aItem: LTGuestItemView) {
//        switch aItem {
//        case mActivityItemView:
//            delegate?.groupGuestThemeView(skiActivity: self)
//        case mLevelItemView:
//            delegate?.groupGuestThemeView(skiLevel: self)
//        default:
//            break
//        }
//    }
//}
