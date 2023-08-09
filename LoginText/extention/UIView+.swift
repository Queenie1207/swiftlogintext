//
//  UIView+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit

extension UIView {

    @IBInspectable var masksToBounds: Bool {
        set {
            self.layer.masksToBounds = newValue
        }
        get {
            return self.layer.masksToBounds
        }
    }

    @IBInspectable var cornerRadius: CGFloat {
        set {
            self.layer.cornerRadius = newValue
        }
        get {
            return self.layer.cornerRadius
        }
    }

    @IBInspectable var borderWidth: CGFloat {
        set {
            self.layer.borderWidth = newValue
        }
        get {
            return self.layer.borderWidth
        }
    }

    @IBInspectable var borderColor: UIColor? {
        set {
            self.layer.borderColor = newValue?.cgColor
        }
        get {
            if let _cgColor: CGColor = self.layer.borderColor {
                return UIColor(cgColor: _cgColor)
            } else {
                return nil
            }
        }
    }

    @IBInspectable var shadowColor: UIColor? {
        set {
            self.layer.shadowColor = newValue?.cgColor
        }
        get {
            if let _cgColor: CGColor = self.layer.borderColor {
                return UIColor(cgColor: _cgColor)
            } else {
                return nil
            }
        }
    }

    @IBInspectable var shadowOffset: CGSize {
        set {
            self.layer.shadowOffset = newValue
        }
        get {
            return self.layer.shadowOffset
        }
    }
    @IBInspectable var shadowOpacity: Float {
        set {
            self.layer.shadowOpacity = newValue
        }
        get {
            return 0.5
        }
    }
    
    @IBInspectable var isShowShadow:Bool {
        set {
            self.showShadow(newValue)

        } get {
            self.showShadow(false)
            return false
        }
    }

    /// 參考資料 https://medium.com/jeremy-xue-s-blog/swift-%E5%AF%A6%E7%8F%BE%E8%99%9B%E7%B7%9A%E6%95%88%E6%9E%9C-2a06ea1c7845
    func makeDottedLine(dottedLineWidth lineWidth: CGFloat = 1.0, lineDashPattern dashPassern: [NSNumber] = [5, 3]) {
        let shapeLayer = CAShapeLayer()
        let shapeLayerName: String = "DottedLineLayer"
        shapeLayer.name = shapeLayerName
        shapeLayer.strokeColor = UIColor.gray.cgColor
        shapeLayer.lineWidth = lineWidth
        let startPoint = CGPoint(x: 0, y: self.bounds.maxY)
        let endPoint = CGPoint(x: self.bounds.maxX, y: self.bounds.maxY)
        let path = CGMutablePath()
        path.addLines(between: [startPoint, endPoint])
        shapeLayer.path = path
        shapeLayer.lineDashPattern = dashPassern
        if let layer: CALayer = layer.sublayers?.first(where: { $0.name == shapeLayerName }) {
            layer.removeFromSuperlayer()
        }
        self.layer.addSublayer(shapeLayer)
    }

    func addConstraintsWithFormatString(formate: String, views: UIView...) {

        var viewsDictionary = [String: UIView]()

        for (index, view) in views.enumerated() {
            let key = "v\(index)"
            view.translatesAutoresizingMaskIntoConstraints = false
            viewsDictionary[key] = view
        }

        addConstraints(NSLayoutConstraint.constraints(withVisualFormat: formate, options: NSLayoutConstraint.FormatOptions(), metrics: nil, views: viewsDictionary))

    }
    func addTapGesture(tapNumber: Int, target: Any, action: Selector) {
      let tap = UITapGestureRecognizer(target: target, action: action)
      tap.numberOfTapsRequired = tapNumber
      addGestureRecognizer(tap)
      isUserInteractionEnabled = true
    }

    // ->1
    enum Direction: Int {
      case topToBottom = 0
      case bottomToTop
      case leftToRight
      case rightToLeft
    }

    func startShimmeringAnimation(animationSpeed: Float = 1.4, direction: Direction = .leftToRight, repeatCount: Float = MAXFLOAT) {
      self.isHidden = false

      // Create color  ->2
        let lightColor = UIColor(displayP3Red: 1.0, green: 1.0, blue: 1.0, alpha: 0.1).cgColor
        let blackColor = UIColor.white.cgColor

      // Create a CAGradientLayer  ->3
      let gradientLayer = CAGradientLayer()
      gradientLayer.colors = [blackColor, lightColor, blackColor]
      gradientLayer.frame = CGRect(x: -self.bounds.size.width, y: -self.bounds.size.height, width: 3 * self.bounds.size.width, height: 3 * self.bounds.size.height)

      switch direction {
      case .topToBottom:
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)

      case .bottomToTop:
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 1.0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 0.0)

      case .leftToRight:
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)

      case .rightToLeft:
        gradientLayer.startPoint = CGPoint(x: 1.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 0.0, y: 0.5)
      }

      gradientLayer.locations =  [0.35, 0.50, 0.65] // [0.4, 0.6]
      self.layer.mask = gradientLayer
      // Add animation over gradient Layer  ->4
      CATransaction.begin()
      let animation = CABasicAnimation(keyPath: "locations")
      animation.fromValue = [0.0, 0.1, 0.2]
      animation.toValue = [0.8, 0.9, 1.0]
      animation.duration = CFTimeInterval(animationSpeed)
      animation.repeatCount = repeatCount
      CATransaction.setCompletionBlock { [weak self] in
        guard let strongSelf = self else { return }
        strongSelf.layer.mask = nil
      }
      gradientLayer.add(animation, forKey: "shimmerAnimation")
      CATransaction.commit()
    }

    func stopShimmeringAnimation() {
      self.layer.mask = nil
        self.isHidden = true
    }
    
    func showShadow(_ isShowShadow: Bool = true) {
        self.layer.shadowColor = isShowShadow ? UIColor.lightGray.cgColor : nil
        self.layer.shadowOffset = isShowShadow ? CGSize(width: 2.0, height: 2.0) : CGSize.zero
        self.layer.shadowOpacity = isShowShadow ? 0.7 : 0.0
        self.layer.shadowRadius = isShowShadow ? 3.0 : 0.0
    }
    /// 獲取view在window畫面中的CGRect位置座標
    var globalFrame :CGRect? {
        return self.superview?.convert(self.frame, to: nil)
    }
}

