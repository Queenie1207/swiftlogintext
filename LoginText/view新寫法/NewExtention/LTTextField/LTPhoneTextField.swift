////
////  LTPhoneTextField.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by 小郭 on 2023/5/18.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//protocol LTPhoneTextFieldDelegate: AnyObject {
//    func ltPhoneTextField(view: LTPhoneTextField, tapNationCodeTextField: UITextField)
//    func ltPhoneTextField(view: LTPhoneTextField, tapPhoneTextField: UITextField)
//}
//
//@IBDesignable
//class LTPhoneTextField: UIView {
//    private let mNationCodeTextField: UITextField = UITextField()
//    private let mPhoneTextField: UITextField = UITextField()
//    private let mLineView: UIView = UIView()
//    
//    private var mErrorLabel: UILabel = UILabel()
//    private var mFloatTitleLabel: UILabel = UILabel()
//    private var mIconButton: UIButton = UIButton()
//    private var mIconArrowButton: UIButton = UIButton()
//    private let mRequiredRedPointLabel: UILabel = UILabel()
//    private var mTextInset: UIEdgeInsets = UIEdgeInsets(top: 17.0, left: 5.0, bottom: 17.0, right: 0.0)
//    private var mLineNColor: UIColor = UIColor.black22 // UIColor(red: 107 / 255, green: 107 / 255, blue: 105 / 255, alpha: 1.0)
//    private var mLineHColor: UIColor = UIColor.grapefruit
//    private var mPlaceholderNColor: UIColor = UIColor.lightGrey153
//    private var mPlaceholderFont: UIFont = UIFont.systemFont(ofSize: 14.0)
//    private var mPhoneLimit: (phoneMin: Int, phoneMax: Int) = (phoneMin: 7, phoneMax: 11)
//
//    weak var delegate: LTPhoneTextFieldDelegate?
//    var error: String? = nil {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var isRequired: Bool = false {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var title: String? = nil {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var nationCode: String? = nil {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var phoneNum: String? = nil {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var nationCodePlaceholder: String? {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var phoneNumPlaceholder: String? {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var showSecureButton: Bool = false {
//        didSet {
//            update()
//        }
//    }
//    
//    /// 輸入框樣式
//    @IBInspectable var isInputBoxType: Bool = true {
//        didSet {
//            update()
//        }
//    }
//    
//    @IBInspectable var isSuccessData: Bool = false {
//        didSet {
//            update()
//        }
//    }
//    
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        setup()
//    }
//    
//    required init?(coder aDecoder: NSCoder) {
//        super.init(coder: aDecoder)
//        setup()
//    }
//    
//    override func awakeFromNib() {
//        super.awakeFromNib()
//        setup()
//    }
//    
//    override func layoutSubviews() {
//        super.layoutSubviews()
//        update()
//    }
//    
//    private func setup() {
//        mNationCodeTextField.attributedPlaceholder = NSAttributedString(string: nationCodePlaceholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: mPlaceholderNColor])
//        mPhoneTextField.attributedPlaceholder = NSAttributedString(string: phoneNumPlaceholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: UIColor.red255])
//        mFloatTitleLabel.textAlignment = .left
//        mFloatTitleLabel.textColor = UIColor.black22
//        mFloatTitleLabel.font = UIFont.boldSystemFont(ofSize: 12)
//        mRequiredRedPointLabel.textColor = UIColor.brandRed
//        mRequiredRedPointLabel.font = UIFont.systemFont(ofSize: 12.0)
//        mPhoneTextField.addTarget(self, action: #selector(onEditingChangeHandler), for: .editingChanged)
//        self.addSubview(mFloatTitleLabel)
//        self.addSubview(mLineView)
//        self.addSubview(mNationCodeTextField)
//        self.addSubview(mPhoneTextField)
//        self.addSubview(mRequiredRedPointLabel)
//        mNationCodeTextField.delegate = self
//        mPhoneTextField.delegate = self
//        mErrorLabel.textAlignment = .left
//        mErrorLabel.font = UIFont.systemFont(ofSize: 12.0)
//        mErrorLabel.textColor = UIColor.brandRed
//        // configure error label supports 2 lines
//        mErrorLabel.numberOfLines = 2
//        self.addSubview(mErrorLabel)
//        mIconButton.frame = CGRect(x: 0.0, y: 0.0, width: 14.0, height: 14.0)
//        mIconButton.setImage(UIImage(named: "icon_arrow_down_dark"), for: .normal)
//        mIconButton.setImage(UIImage(named: "icon_blueCheck"), for: .selected)
//        mIconArrowButton.setImage(UIImage(named: "icon_arrow_down_dark"), for: .normal)
//        mIconArrowButton.isUserInteractionEnabled = false
//        mNationCodeTextField.addTapGesture(tapNumber: 1, target: self, action: #selector(onTapTextFieldHandler(_:)))
//        updateTestFieldInset()
//    }
//    
//    @objc private func onTapTextFieldHandler(_ gesture: UITapGestureRecognizer) {
//        if let textField: UITextField = gesture.view as? UITextField {
//            error = nil
//            mPhoneTextField.resignFirstResponder()
//            textField.resignFirstResponder()
//            switch textField {
//            case mNationCodeTextField:
//                delegate?.ltPhoneTextField(view: self, tapNationCodeTextField: textField)
//            default:
//                break
//            }
//        }
//    }
//    
//    private func updateTestFieldInset() {
//        let _ = mNationCodeTextField.textRect(forBounds: mNationCodeTextField.frame).inset(by: mTextInset)
//        let _ = mPhoneTextField.textRect(forBounds: mPhoneTextField.frame).inset(by: mTextInset)
//        let _ = mNationCodeTextField.editingRect(forBounds: mNationCodeTextField.frame).inset(by: mTextInset)
//        let _ = mPhoneTextField.editingRect(forBounds: mPhoneTextField.frame).inset(by: mTextInset)
//    }
//    
//    func setLimitationFactor(limit: (phoneMin: Int, phoneMax: Int)) {
//        mPhoneLimit = limit
//    }
//    
//    private func update() {
//        self.updateFloatTitle()
//        self.updateTextField()
//        self.updateLine()
//        self.updateError()
//        self.updateSecure()
//        self.updateTestFieldInset()
//    }
//    
//    private func updateFloatTitle() {
//        mFloatTitleLabel.frame = CGRect(x: 0.0, y: 0.0, width: self.frame.size.width, height: 17.0)
//        mFloatTitleLabel.text = title
//        if isRequired {
//            mFloatTitleLabel.sizeToFit()
//            mRequiredRedPointLabel.text = "*"
//            mRequiredRedPointLabel.frame = CGRect(x: mFloatTitleLabel.frame.maxX, y: 2, width: 10, height: 10)
//        } else {
//            mRequiredRedPointLabel.text = nil
//        }
//    }
//    
//    private func updateTextField() {
//        mNationCodeTextField.attributedPlaceholder = NSAttributedString(string: nationCodePlaceholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: mPlaceholderNColor])
//        mPhoneTextField.attributedPlaceholder = NSAttributedString(string: phoneNumPlaceholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: mPlaceholderNColor])
//
//        mNationCodeTextField.borderStyle = .none
//        mNationCodeTextField.textAlignment = .left
//        mNationCodeTextField.font = UIFont.systemFont(ofSize: 16.0)
//        mNationCodeTextField.tintColor = mLineNColor
//        mNationCodeTextField.frame = CGRect(x: 0, y: mFloatTitleLabel.frame.maxY, width: 80.0, height: 34)
//        mNationCodeTextField.text = nationCode
//        mNationCodeTextField.keyboardType = .numberPad
//        mPhoneTextField.borderStyle = .none
//        mPhoneTextField.textAlignment = .left
//        mPhoneTextField.font = UIFont.systemFont(ofSize: 16.0)
//        mPhoneTextField.tintColor = mLineNColor
//        mPhoneTextField.frame = CGRect(x: mNationCodeTextField.frame.maxX + mTextInset.top, y: mFloatTitleLabel.frame.maxY, width: self.frame.size.width - mNationCodeTextField.frame.maxX - mTextInset.top, height: 34)
//        mPhoneTextField.text = phoneNum
//        mPhoneTextField.keyboardType = .numberPad
//    }
//    
//    private func updateLine() {
//        mLineView.frame = CGRect(x: 0.0, y: self.frame.size.height - 1, width: self.frame.size.width, height: 1.0)
//        if mPhoneTextField.isEditing == false {
//            mLineView.backgroundColor = ((error ?? "").isEmpty == true) ? mLineNColor : mLineHColor
//        } else {
//            mLineView.backgroundColor = mLineNColor
//        }
//    }
//    
//    private func updateError() {
//        mErrorLabel.text = error
//        // configure label height 30
//        mErrorLabel.frame = CGRect(x: 0, y: mLineView.frame.maxY, width: self.frame.size.width - 5, height: 20)
//    }
//    
//    private func updateSecure() {
//        mNationCodeTextField.rightView = mIconArrowButton
//        mNationCodeTextField.rightViewMode = .always
//        
//        if isInputBoxType && isSuccessData {
//            mIconButton.isSelected = true
//            mPhoneTextField.rightView = mIconButton
//            mPhoneTextField.rightViewMode = .always
//            mTextInset.right = 24.0
//        } else {
//            mIconButton.isSelected = false
//            mPhoneTextField.rightView = isInputBoxType ? nil : mIconButton
//        }
//    }
//    
//    @objc private func onEditingChangeHandler(_ sender: UITextField) {
//        if sender == mPhoneTextField {
//            sender.maxRangPrePregReplace(11, pattern: "[^0-9]")
//            phoneNum = sender.text
//            error = nil
//        }
//    }
//    
//    func checkIsSuccessData() {
//        if mPhoneTextField.text == "" {
//            self.isSuccessData = false
////            error = "請輸入正確的手機號碼"
//            return
//        }
//        
//        if (mPhoneTextField.text?.count ?? 0) < 7 {
//            self.isSuccessData = false
//            error = "請輸入正確的手機號碼"
//            return
//        }
//        
//        switch nationCode {
//        case "+886":
//            guard let _countNum: Int = phoneNum?.count, _countNum == 10, phoneNum?.prefix(1) == "0" else {
//                if phoneNum?.count == 9, phoneNum?.prefix(1) == "9" {
//                    self.isSuccessData = true
//                    return
//                }
//                self.isSuccessData = false
//                error = "請輸入正確的手機號碼"
//                return
//            }
//            self.isSuccessData = true
//        case "+86":
//// phoneNum?.match("^1(?:3\\d{3}|5[^4\\D]\\d{2}|8\\d{3}|7(?:[01356789]\\d{2}|4(?:0\\d|1[0-2]|9\\d))|9[189]\\d{2}|6[567]\\d{2}|4(?:[14]0\\d{3}|[68]\\d{4}|[579]\\d{2}))\\d{6}$") == true
//            guard phoneNum?.count == 11 else {
//                self.isSuccessData = false
//                error = "請輸入正確的手機號碼"
//                return
//            }
//            self.isSuccessData = true
//        default:
//            break
//        }
//        self.isSuccessData = true
//    }
//}
//
//extension LTPhoneTextField: UITextFieldDelegate {
//    // 文本字段結束編輯
//    func textFieldDidEndEditing(_ textField: UITextField) {
//        error = nil
//        delegate?.ltPhoneTextField(view: self, tapPhoneTextField: mPhoneTextField)
//        checkIsSuccessData()
////        delegate?.ltPhoneTextField(view: self, tapPhoneTextField: mPhoneTextField)
////        if let _textField: LTFloatTitleTextField = textField as? LTFloatTitleTextField {
////            if _textField == mTelTextField {
////                mCountryCodeTextField.error = validateTextField(textField)
////            } else {
////                _textField.error = validateTextField(textField)
////            }
////        }
//    }
//
//    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
//        return true
//    }
//    
////     func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
////        var bool: Bool = true
////            switch textField {
////         case mPhoneTextField:
////                bool = range.location < 11 ? true : false
////            default:
////               break
////          }
////     return bool
////    }
//}
