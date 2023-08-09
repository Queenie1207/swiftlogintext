////
////  TourGuestThemeSkiView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by 譚舒媛 on 2023/5/24.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//protocol TourGuestThemeSkiViewDelegate: AnyObject {
//    func tourGuestThemeSkiView(didClick view: TourGuestThemeSkiView, type: TextFieldType)
//}
//
//class TourGuestThemeSkiView: BaseXibView {
//    @IBOutlet weak private var mLTTitleGradientView: LTTitleGradientContentView!
//    @IBOutlet weak private var mActivityTypeTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mLevelTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mHeightTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mWeightTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mFootLengthTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mSnowPantCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mSnowSelfCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mJoinSkiCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mTicketCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mSnowPantButton: UIButton!
//    @IBOutlet weak private var mSnowSelfButton: UIButton!
//    @IBOutlet weak private var mJoinSkiButton: UIButton!
//    @IBOutlet weak private var mTicketButton: UIButton!
//    @IBOutlet weak private var mSkiRuleButton: UIButton!
//    @IBOutlet weak private var mActivityButton: UIButton!
//    @IBOutlet weak private var mLevelButton: UIButton!
//    private var mViewModel: TourGuestViewModel!
//    weak var delegate: TourGuestThemeSkiViewDelegate?
//    
////    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
////        self.endEditing(false)
////    }
//    
//    var themeTitle: String = "滑雪資料" {
//        didSet {
//            mLTTitleGradientView.title = themeTitle
//            mLTTitleGradientView.hiddenSubTitle = true
//        }
//    }
//    
//    func setData(guestModel: TourGuestViewModel) {
//        mViewModel = guestModel
//        
//        if let _activity: Int = guestModel.tempSkiData.activity {
//            switch _activity {
//            case 1:
//                mActivityTypeTextFeild.text = "活動 - 滑雪"
//            case 2:
//                mActivityTypeTextFeild.text = "活動 - 雪板"
//            case 3:
//                mActivityTypeTextFeild.text = "活動 - 不滑雪"
//            default:
//                mActivityTypeTextFeild.text = nil
//            }
//        }
//        
//        if let _level: Int = guestModel.tempSkiData.level {
//            mLevelTextFeild.text = "職能分級 - \(_level)級"
//        } else {
//            mLevelTextFeild.title = nil
//        }
//        mHeightTextFeild.text = guestModel.tempSkiData.height?.description
//        mWeightTextFeild.text = guestModel.tempSkiData.weight?.description
//        if let _feetLength: Double = guestModel.tempSkiData.feetLength {
//            mFootLengthTextFeild.text = Int(_feetLength).description
//        } else {
//            mFootLengthTextFeild.text = nil
//        }
//        mSnowPantCheckBoxBtn.isSelected = guestModel.tempSkiData.isSnowPants ?? false
//        mSnowSelfCheckBoxBtn.isSelected = guestModel.tempSkiData.isSnowSelf ?? false
//        mTicketCheckBoxBtn.isSelected = guestModel.tempSkiData.isTicket ?? false
//        mJoinSkiCheckBoxBtn.isSelected = guestModel.tempSkiData.isJoinSki ?? false
//    }
//    
//    // CV點擊完成時，對每個欄位做檢核
//    func validate() -> Bool {
//        guard let _activity: String = mActivityTypeTextFeild.text, !_activity.isEmpty else {
//            mActivityTypeTextFeild.error = "此欄位必填"
//            return false
//        }
//        
//        guard let _level: String = mLevelTextFeild.text, !_level.isEmpty else {
//            mLevelTextFeild.error = "此欄位必填"
//            return false
//        }
//        
//        guard let _heightText: String = mHeightTextFeild.text, !_heightText.isEmpty else {
//            mHeightTextFeild.error = "此欄位必填"
//            return false
//        }
//        
//        guard let _weightText: String = mWeightTextFeild.text, !_weightText.isEmpty else {
//            mWeightTextFeild.error = "此欄位必填"
//            return false
//        }
//        
//        guard let _footLength: String = mFootLengthTextFeild.text, !_footLength.isEmpty else {
//            mFootLengthTextFeild.error = "此欄位必填"
//            return false
//        }
//        if checkTextField(mWeightTextFeild) == false {
//            return false
//        }
//        if checkTextField(mHeightTextFeild) == false {
//            return false
//        }
//        if checkTextField(mFootLengthTextFeild) == false {
//            return false
//        }
//        mViewModel.tempSkiData.height = Int(_heightText)
//        mViewModel.tempSkiData.weight = Int(_weightText)
//        mViewModel.tempSkiData.feetLength = Double(_footLength)
//        mViewModel.tempSkiData.isSnowPants = mSnowPantCheckBoxBtn.isSelected
//        mViewModel.tempSkiData.isSnowSelf = mSnowSelfCheckBoxBtn.isSelected
//        mViewModel.tempSkiData.isJoinSki = mJoinSkiCheckBoxBtn.isSelected
//        mViewModel.tempSkiData.isTicket = mTicketCheckBoxBtn.isSelected
//        return true
//    }
//    
//    // 即時檢查
//    private func checkTextField(_ textField: UITextField) -> Bool {
//        switch textField {
//        case mHeightTextFeild:
//            guard let height: Int = Int(textField.text ?? ""), (1 ... 255).contains(height) else {
//                mHeightTextFeild.error = "身高限制1-255公分"
//                return false
//            }
//            
//        case mWeightTextFeild:
//            guard let weight = Int(textField.text ?? ""), (1 ... 255).contains(weight) else {
//                mWeightTextFeild.error = "體重限制1-255公斤"
//                return false
//            }
//        case mFootLengthTextFeild:
//            guard let length = Float(textField.text ?? ""), (0.1 ... 99.9).contains(length) else {
//                mFootLengthTextFeild.error = "腳掌長限制0.1-99.9公分"
//                return false
//            }
//        default:
//            break
//        }
//        return true
//    }
//    
//    @IBAction func onEditingChangeHandler(_ sender: UITextField) {
//        if let _textField: LTFloatTitleTextField = sender as? LTFloatTitleTextField {
//            _textField.error = nil
//            let _ = checkTextField(_textField)
//        }
//    }
//    
//    @IBAction func onClickButtonHandler(_ sender: UIButton) {
//        switch sender {
//        case mSkiRuleButton:
//            delegate?.tourGuestThemeSkiView(didClick: self, type: .skiSaveRule)
//        case mActivityButton:
//            delegate?.tourGuestThemeSkiView(didClick: self, type: .skiActivity)
//        case mLevelButton:
//            delegate?.tourGuestThemeSkiView(didClick: self, type: .skiLevel)
//        case mSnowPantButton:
//            mSnowPantCheckBoxBtn.isSelected.toggle()
//        case mSnowSelfButton:
//            mSnowSelfCheckBoxBtn.isSelected.toggle()
//        case mJoinSkiButton:
//            mJoinSkiCheckBoxBtn.isSelected.toggle()
//        case mTicketButton:
//            mTicketCheckBoxBtn.isSelected.toggle()
//        default:
//            break
//        }
//    }
//}
