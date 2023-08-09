////
////  LTTextField.swift
////  com.liontravel.ios.consumer
////
////  Created by roja on 2018/11/20.
////  Copyright © 2018 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//@IBDesignable
//class LTTextField: UITextField {
//    private var mLineView: UIView = UIView()
//    private var mErrorLabel: UILabel = UILabel()
//    private var mPlaceholderLabel: UILabel = UILabel()
//    private var mSecureButton: UIButton = UIButton()
//    
//    private var mTextInset: UIEdgeInsets = UIEdgeInsets(top: 17.0, left: 5.0, bottom: 17.0, right: 0.0)
//    private var mLineNColor: UIColor = UIColor(red: 107 / 255, green: 107 / 255, blue: 105 / 255, alpha: 1.0)
//    private var mLineHColor: UIColor = UIColor.grapefruit
//    private var mPlaceholderNColor: UIColor = UIColor.greyishBrown.withAlphaComponent(0.8)
//    private var mPlaceholderHColor: UIColor = UIColor.grapefruit
//    private var mPlaceholderFont: UIFont = UIFont.systemFont(ofSize: 14.0)
//    
//    var error: String? = nil {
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
//    @IBInspectable var textingTintColor: UIColor = .strawberry {
//        didSet {
//            self.tintColor = textingTintColor
//        }
//    }
//    
//    override var placeholder: String? {
//        didSet {
//            update()
//        }
//    }
//    
//    override var clearButtonMode: UITextField.ViewMode {
//        didSet {
//            update()
//        }
//    }
//    
//    override var isSecureTextEntry: Bool {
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
//    override func textRect(forBounds bounds: CGRect) -> CGRect {
//        return bounds.inset(by: mTextInset)
//    }
//    
//    override func editingRect(forBounds bounds: CGRect) -> CGRect {
//        return bounds.inset(by: mTextInset)
//    }
//    
//    private func setup() {
//        self.borderStyle = .none
//        self.textAlignment = .left
//        self.font = UIFont.systemFont(ofSize: 18.0)
//        self.tintColor = UIColor.strawberry
//        self.attributedPlaceholder = NSAttributedString(string: placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: UIColor.clear])
//        
//        self.addSubview(mLineView)
//        
//        mErrorLabel.textAlignment = .left
//        mErrorLabel.font = UIFont.systemFont(ofSize: 12.0)
//        mErrorLabel.textColor = UIColor.vacButtonRed
//        // configure error label supports 2 lines
//        mErrorLabel.numberOfLines = 2
//        self.addSubview(mErrorLabel)
//        
//        mPlaceholderLabel.textAlignment = .left
//        self.addSubview(mPlaceholderLabel)
//        
//        mSecureButton.frame = CGRect(x: 0.0, y: 0.0, width: 20.0, height: 20.0)
//        mSecureButton.setImage(UIImage(named: "btn_eye_h"), for: .normal)
//        mSecureButton.setImage(UIImage(named: "btn_eye_n"), for: .selected)
//        mSecureButton.addTarget(self, action: #selector(onSecureButtonHandler), for: .touchUpInside)
//    }
//    
//    @objc private func onSecureButtonHandler() {
//        self.isSecureTextEntry = !self.isSecureTextEntry
//    }
//    
//    private func update() {
//        DispatchQueue.main.async {
//            UIView.animate(withDuration: 0.2) {
//                self.updateLine()
//                self.updateError()
//                self.updatePlaceholder()
//                self.updateSecure()
//            }
//        }
//    }
//    
//    private func updateLine() {
//        mLineView.frame = CGRect(x: 0.0, y: self.frame.size.height - mTextInset.bottom - 1.0, width: self.frame.size.width, height: 1.0)
//        if self.isEditing == false {
//            mLineView.backgroundColor = ((error ?? "").isEmpty == true) ? mLineNColor : mLineHColor
//        } else {
//            mLineView.backgroundColor = mLineHColor
//        }
//    }
//    
//    private func updateError() {
//        mErrorLabel.text = error
//        // configure label height 30
//        mErrorLabel.frame = CGRect(x: mTextInset.left + 2.0, y: self.frame.size.height - mTextInset.bottom, width: self.frame.size.width - mTextInset.left + 2.0, height: 30)
//    }
//    
//    private func updatePlaceholder() {
//        if self.isEditing == false {
//            if (self.text ?? "").isEmpty == true {
//                mPlaceholderLabel.text = placeholder
//                mPlaceholderLabel.textColor = mPlaceholderNColor
//                mPlaceholderLabel.font = self.font
//                mPlaceholderLabel.frame = CGRect(x: mTextInset.left, y: mTextInset.top, width: self.frame.size.width - mTextInset.left - mTextInset.right, height: self.frame.size.height - mTextInset.top - mTextInset.bottom)
//                
//            } else {
//                mPlaceholderLabel.text = (title == nil) ? placeholder : title
//                mPlaceholderLabel.textColor = ((error ?? "").isEmpty == true) ? mPlaceholderNColor : mPlaceholderHColor
//                mPlaceholderLabel.font = mPlaceholderFont
//                mPlaceholderLabel.frame = CGRect(x: mTextInset.left, y: 0.0, width: self.frame.size.width - mTextInset.left - mTextInset.right, height: mTextInset.top)
//            }
//        } else {
//            mPlaceholderLabel.text = (title == nil) ? placeholder : title
//            mPlaceholderLabel.textColor = mPlaceholderHColor
//            mPlaceholderLabel.font = mPlaceholderFont
//            mPlaceholderLabel.frame = CGRect(x: mTextInset.left, y: 0.0, width: self.frame.size.width - mTextInset.left - mTextInset.right, height: mTextInset.top)
//        }
//    }
//    
//    private func updateSecure() {
//        mSecureButton.isSelected = isSecureTextEntry
//        if showSecureButton == true {
//            self.rightView = mSecureButton
//            self.rightViewMode = .always
//            mTextInset.right = 24.0
//        } else {
//            self.rightView = nil
//            self.rightViewMode = .never
//            mTextInset.right = (clearButtonMode != .never) ? 24.0 : 0.0
//        }
//    }
//}
//
//extension UITextField {
//    func maxRangPrePregReplace(_ maxRange: Int, pattern: String) {
//        if self.markedTextRange == nil {
//           let cursorPostion = self.offset(from: self.endOfDocument, to: self.selectedTextRange!.end)
////           let pattern = "[^0-9]"
//           // 替換後的字串(過濾非中文字)
//           var replaceStr: String = self.text!.pregReplace(pattern: pattern, with: "")
//           // 長度超過限制直接截斷
//           if replaceStr.count > maxRange {
//               replaceStr = String(replaceStr.prefix(maxRange))
//           }
//            self.text = replaceStr
//           // 讓光標停留在正確位置
//            guard let targetPostion = self.position(from: self.endOfDocument, offset: cursorPostion) else { return }
//            self.selectedTextRange = self.textRange(from: targetPostion, to: targetPostion)
//       }
//    }
//    
//    func maxRangPrePregReplaceOfChiness(_ maxRange: Int, pattern: String) {
//        if self.markedTextRange == nil {
//            guard let textRange = selectedTextRange else { return }
//            let cursorPostion = self.offset(from: self.endOfDocument, to: textRange.end)
//            let text: String = self.text ?? ""
//            if text.isContainsPhoneticCharacters() == false {
////                let pattern = "[^\\u4E00-\\u9FA5]"
//                // 替換後的字串(過濾非中文字)
//                var replaceStr: String = self.text!.pregReplace(pattern: pattern, with: "")
//                // 長度超過限制直接截斷
//                if replaceStr.count > maxRange {
//                    replaceStr = String(replaceStr.prefix(maxRange))
//                }
//                self.text = replaceStr
//                // 讓光標停留在正確位置
//                guard let targetPostion = self.position(from: self.endOfDocument, offset: cursorPostion) else { return }
//                self.selectedTextRange = self.textRange(from: targetPostion, to: targetPostion)
//            }
//        }
//    }
//
//    func checkMaxLength(maxLength aMaxLength: Int) {
//        if self.text!.count > aMaxLength {
//            self.deleteBackward()
//        }
//    }
//}
