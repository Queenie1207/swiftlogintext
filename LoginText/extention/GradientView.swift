//
//  GradientView.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/23.
//

import UIKit

@IBDesignable
class LTGradientView: UIView {
    
    private let mGradientLayer: CAGradientLayer = CAGradientLayer()
    private var mColors: [CGColor] = [
        UIColor(red: 255/255, green: 0/255, blue: 102/255, alpha: 1.0).cgColor,
        UIColor(red: 255/255, green: 21/255, blue: 0/255, alpha: 0.96).cgColor
    ]
    @IBInspectable var colors: [CGColor]  {
        set {
            mColors = newValue
        }
        get {
            return [
                UIColor(red: 255/255, green: 0/255, blue: 102/255, alpha: 1.0).cgColor,
                UIColor(red: 255/255, green: 21/255, blue: 0/255, alpha: 0.96).cgColor
            ]
        }
    }
    
    @IBInspectable var firstColor: UIColor {
        set {
            mColors[0] = newValue.cgColor
        } get {
            return UIColor(red: 255/255, green: 0/255, blue: 102/255, alpha: 1.0)
        }
    }
    
    @IBInspectable var lastColor: UIColor {
        set {
            mColors[1] = newValue.cgColor
        } get {
            return UIColor(red: 255/255, green: 21/255, blue: 0/255, alpha: 0.96)
        }
    }
    
    private var mMasksToBounds: Bool = true
    @IBInspectable var circleOfMasksToBound: Bool {
        set {
            mMasksToBounds = newValue
        } get {
            return true
        }
    }
    private var mShowHightlight: Bool = false
    @IBInspectable var showHighlight: Bool {
        set {
            mShowHightlight = newValue
        } get {
            return false
        }
    }
        
    override init(frame: CGRect) {
        super.init(frame: frame)
        mShowHightlight ? updateHighlightView() : update()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        mShowHightlight ? updateHighlightView() : update()
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        mShowHightlight ? updateHighlightView() : update()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        mShowHightlight ? updateHighlightView() : update()
    }
    
    private func update() {
        mGradientLayer.frame = CGRect(x: 0.0, y: 0.0, width: self.bounds.size.width, height: self.bounds.size.height)
        mGradientLayer.colors = mColors
        mGradientLayer.startPoint = CGPoint(x: 1.0, y: 0.5)
        mGradientLayer.endPoint = CGPoint(x: 0.0, y: 0.5)
        self.layer.insertSublayer(mGradientLayer, at: 0)
        
        self.layer.cornerRadius = self.bounds.size.height / 2.0
        self.layer.masksToBounds = mMasksToBounds // true
    }
    // TODO: 優化寫法
    private func updateHighlightView() {
        mGradientLayer.frame = CGRect(x: 0.0, y: 0.0, width: self.bounds.size.width, height: self.bounds.size.height)
        mGradientLayer.colors = [
            UIColor(red: 255, green: 255, blue: 255, alpha: 0.0).cgColor,
            UIColor(red: 255, green: 255, blue: 255, alpha: 0.9).cgColor
        ]
        mGradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        mGradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)
        self.layer.insertSublayer(mGradientLayer, at: 0)
        self.layer.cornerRadius = 0.0
        self.layer.masksToBounds = mMasksToBounds

    }
    
}

