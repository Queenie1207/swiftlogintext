////
////  LTFloatTitleTextField.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by 小郭 on 2023/5/18.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//@IBDesignable
//class LTFloatTitleTextField: UITextField {
//    private var mLineView: UIView = UIView()
//    private var mErrorLabel: UILabel = UILabel()
//    private var mFloatTitleLabel: UILabel = UILabel()
//    private var mIconButton: UIButton = UIButton()
//    private let mRequiredRedPointLabel: UILabel = UILabel()
//    private let mNoticLabel: UILabel = UILabel()
//    private var mTextInset: UIEdgeInsets = UIEdgeInsets(top: 17.0, left: 0.0, bottom: 17.0, right: 0.0)
//    private var mLineNColor: UIColor = UIColor.lightGrey153
//    private var mLineEditColor: UIColor = UIColor.black22
//    private var mLineHColor: UIColor = UIColor.grapefruit
//    private var mPlaceholderNColor: UIColor = UIColor.lightGrey153 // UIColor.greyishBrown.withAlphaComponent(0.8)
//    private var mPlaceholderFont: UIFont = UIFont.systemFont(ofSize: 14.0)
//    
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
//    @IBInspectable var notice: String? = nil {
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
//        self.font = UIFont.systemFont(ofSize: 16.0)
//        self.tintColor = mLineEditColor
//        self.attributedPlaceholder = NSAttributedString(string: placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: mPlaceholderNColor])
//        mFloatTitleLabel.textAlignment = .left
//        mFloatTitleLabel.textColor = UIColor.black22
//        mFloatTitleLabel.font = UIFont.boldSystemFont(ofSize: 12)
//        mRequiredRedPointLabel.textColor = UIColor.brandRed
//        mRequiredRedPointLabel.font = UIFont.systemFont(ofSize: 12.0)
//        mNoticLabel.textColor = .assistBlue
//        mNoticLabel.font = UIFont.systemFont(ofSize: 16.0)
//        self.addSubview(mFloatTitleLabel)
//        self.addSubview(mLineView)
//        self.addSubview(mRequiredRedPointLabel)
//        self.addSubview(mNoticLabel)
//        mErrorLabel.textAlignment = .left
//        mErrorLabel.font = UIFont.systemFont(ofSize: 12.0)
//        mErrorLabel.textColor = UIColor.brandRed
//        // configure error label supports 2 lines
//        mErrorLabel.numberOfLines = 2
//        self.addSubview(mErrorLabel)
//        mIconButton.frame = CGRect(x: 0.0, y: 0.0, width: 20.0, height: 20.0)
//        mIconButton.setImage(UIImage(named: "icon_arrow_down_dark"), for: .normal)
//        mIconButton.setImage(UIImage(named: "icon_blueCheck"), for: .selected)
//        mIconButton.isUserInteractionEnabled = false
//    }
//    
//    private func update() {
//        self.attributedPlaceholder = NSAttributedString(string: placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: mPlaceholderNColor])
//        self.updateFloatTitle()
//        self.updateRequired()
//        self.updateLine()
//        self.updateError()
//        self.updateSecure()
//        self.updateNotice()
//    }
//    
//    private func updateFloatTitle() {
//        mFloatTitleLabel.frame = CGRect(x: 0.0, y: 0.0, width: self.frame.size.width, height: 17.0)
//        mFloatTitleLabel.text = title
//    }
//    
//    private func updateRequired() {
//        mRequiredRedPointLabel.text = isRequired ? "*" : nil
//        if isRequired {
//            mFloatTitleLabel.sizeToFit()
//            mRequiredRedPointLabel.frame = CGRect(x: mFloatTitleLabel.frame.maxX, y: 2, width: 10, height: 10)
//        } else {
//            mRequiredRedPointLabel.frame = .zero
//        }
//    }
//    
//    private func updateLine() {
//        mLineView.frame = CGRect(x: 0.0, y: self.frame.size.height - mTextInset.bottom - 1.0, width: self.frame.size.width, height: 1.0)
//        if self.isEditing == false {
//            if (error ?? "").isEmpty == false {
//                mLineView.backgroundColor = mLineHColor
//            } else {
//                mLineView.backgroundColor = (self.text ?? "").isEmpty ? mLineNColor : mLineEditColor
//            }
//        } else {
//            mLineView.backgroundColor = mLineEditColor
//        }
//    }
//    
//    private func updateError() {
//        mErrorLabel.text = error
//        // configure label height 30
//        mErrorLabel.frame = CGRect(x: mTextInset.left, y: self.frame.size.height - mTextInset.bottom, width: self.frame.size.width - mTextInset.left + 2.0, height: 20)
//    }
//    
//    private func updateSecure() {
//        if isInputBoxType && isSuccessData {
//            mIconButton.isSelected = true
//            self.rightView = mIconButton
//            self.rightViewMode = .always
//            mTextInset.right = 24.0
//        } else {
//            mIconButton.isSelected = false
//            self.rightView = isInputBoxType ? nil : mIconButton
//            self.rightViewMode = self.rightView == nil ? .never : .always
//            mTextInset.right = (clearButtonMode != .never) ? 24.0 : 0.0
//        }
//    }
//    
//    private func updateNotice() {
//        var originX: CGFloat = self.frame.size.width - (self.rightView?.frame.maxX ?? 0.0)
//        mNoticLabel.frame = CGRect(x: originX, y: self.frame.size.height - mTextInset.bottom - mTextInset.top - 5, width: self.frame.size.width, height: 30)
//        mNoticLabel.text = notice
//        mNoticLabel.sizeToFit()
//        originX = self.frame.size.width - (self.rightView?.frame.width ?? 0.0) - mNoticLabel.frame.size.width
//        mNoticLabel.frame.origin.x = originX - 10
//    }
//}
