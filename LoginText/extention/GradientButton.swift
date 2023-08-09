//
//  GradientButton.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/23.
//

import UIKit

@IBDesignable
class LTGradientButton: UIButton {
    
    private let mGradientLayer: CAGradientLayer = CAGradientLayer()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setup()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        update()
    }
    
    private func setup() {
        setTitleColor(UIColor.white, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: 20.0)
    }
    
    private func update() {
        mGradientLayer.frame = CGRect(x: 0.0, y: 0.0, width: bounds.size.width, height: bounds.size.height)
        mGradientLayer.colors = [
            UIColor(red: 255/255, green: 0/255, blue: 102/255, alpha: 1.0).cgColor,
            UIColor(red: 255/255, green: 21/255, blue: 0/255, alpha: 0.96).cgColor
        ]
        mGradientLayer.startPoint = CGPoint(x: 1.0, y: 0.5)
        mGradientLayer.endPoint = CGPoint(x: 0.0, y: 0.5)
        layer.insertSublayer(mGradientLayer, at: 0)
        
        layer.cornerRadius = bounds.size.height / 2.0
        layer.masksToBounds = true
    }

    func setGrayColor() {
        guard let sublayers = layer.sublayers,
              let gradientLayer = sublayers.first,
              gradientLayer.isKind(of: CAGradientLayer.self) else { return }
        gradientLayer.isHidden = true
    }
}

extension LTGradientButton {
    func setEnabled(enable aEnable: Bool) {
        guard let sublayers = layer.sublayers,
              let gradientLayer = sublayers.first,
              gradientLayer.isKind(of: CAGradientLayer.self) else { return }
        gradientLayer.isHidden = !aEnable
        isEnabled = aEnable
    }
}

