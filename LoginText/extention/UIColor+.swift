//
//  UIColor+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit

extension UIColor {

    /// 產生單色1*1的正方形 UIImage
    func createColorBackgroundImage(aAlpha: CGFloat = 1.0) -> UIImage {
        let _rect: CGRect = CGRect(x: 0.0, y: 0.0, width: 1.0, height: 1.0)
        UIGraphicsBeginImageContext(_rect.size)
        let _context: CGContext = UIGraphicsGetCurrentContext()!
        _context.setAlpha(aAlpha)
        _context.setFillColor(self.cgColor)
        _context.fill(_rect)

        let _bgimage: UIImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()

        return _bgimage
    }

    static func from(red aRed: UInt, green aGreen: UInt, blue aBlue: UInt, alpha aAlpha: Float = 1.0) -> UIColor {
        let _red: CGFloat = CGFloat(aRed) / 255.0
        let _green: CGFloat = CGFloat(aGreen) / 255.0
        let _blue: CGFloat = CGFloat(aBlue) / 255.0
        return UIColor(red: _red, green: _green, blue: _blue, alpha: CGFloat(aAlpha))
    }

    public var hexString: String? {
        if let components = self.cgColor.components {
            let r = components[0]
            let g = components[1]
            let b = components[2]
            return  String(format: "%02X%02X%02X", (Int)(r * 255), (Int)(g * 255), (Int)(b * 255))
        }
        return nil
    }

    // 假設底色是白色
    static func rgba2rgb(red aRed: UInt, green aGreen: UInt, blue aBlue: UInt, alpha aAlpha: Float) -> UIColor {
        let _red: CGFloat = CGFloat(((1.0 - aAlpha) * Float(255)) + (aAlpha * Float(aRed))) / 255
        let _green: CGFloat = CGFloat(((1.0 - aAlpha) * Float(255)) + (aAlpha * Float(aGreen))) / 255
        let _blue: CGFloat = CGFloat(((1.0 - aAlpha) * Float(255)) + (aAlpha * Float(aBlue))) / 255
        return UIColor(red: _red, green: _green, blue: _blue, alpha: CGFloat(1))
    }

    var redValue: CGFloat { return CIColor(color: self).red }
    var greenValue: CGFloat { return CIColor(color: self).green }
    var blueValue: CGFloat { return CIColor(color: self).blue }

    // 加入alpha值，並轉換為假設底色是白色的色彩
    func alpha2rgb(alpha aAlpha: Float) -> UIColor {
        let _red: CGFloat = CGFloat(((1.0 - aAlpha) * Float(255)) + (aAlpha * Float(redValue)))
        let _green: CGFloat = CGFloat(((1.0 - aAlpha) * Float(255)) + (aAlpha * Float(greenValue)))
        let _blue: CGFloat = CGFloat(((1.0 - aAlpha) * Float(255)) + (aAlpha * Float(blueValue)))
        return UIColor(red: _red, green: _green, blue: _blue, alpha: CGFloat(1))
    }
}

// LionColors
extension UIColor {
    // 考慮要不要色票統一沒有aplha值?? vacBackground有透明:沒透明比例為 12:2
    static var vacBackground: UIColor {
        return UIColor.rgba2rgb(red: 101, green: 95, blue: 90, alpha: 0.15)
    }
    
    static var vacBackgroundGrey: UIColor {
        return UIColor.from(red: 101, green: 95, blue: 90, alpha: 0.15)
    }

    static var vacButtonRed: UIColor {
        return UIColor.from(red: 225, green: 5, blue: 0)
    }

    static var greyishBrown: UIColor {
        return UIColor.from(red: 70, green: 70, blue: 68)
    }
    /// alpha 0.8
    static var greyishBrown8: UIColor {
        return UIColor.from(red: 70, green: 70, blue: 68, alpha: 0.8)
    }
    /// alpha 0.1
    static var greyishBrown1: UIColor {
        return UIColor.from(red: 70, green: 70, blue: 68, alpha: 0.1)
    }
    /// alpha 0.6
    static var greyishBrown6: UIColor {
        return UIColor.from(red: 70, green: 70, blue: 68, alpha: 0.6)
    }
    /// alpha 0.15
    static var greyishBrown15: UIColor {
        return UIColor.from(red: 70, green: 70, blue: 68, alpha: 0.15)
    }
    
    static var strawberry: UIColor {
        return UIColor.from(red: 240, green: 55, blue: 66)
    }
    
    static var strawberry1: UIColor {
        return UIColor.from(red: 240, green: 55, blue: 66,alpha: 0.1)
    }

    static var grapefruit: UIColor {
        return UIColor.from(red: 255, green: 97, blue: 93)
    }

    // 待定義命名之色票
    static var lightGrey231: UIColor {
        return UIColor.from(red: 232, green: 231, blue: 231)
    }

    static var lightGrey212: UIColor {
        return UIColor.from(red: 212, green: 212, blue: 212)
    }

    static var red255: UIColor {
        return UIColor.from(red: 255, green: 5, blue: 0)
    }
    
    static var lightOrange: UIColor {
        return UIColor.from(red: 255, green: 132, blue: 0)
    }
    ///  alpha 0.1
    static var lightOrange1: UIColor {
        return UIColor.from(red: 255, green: 132, blue: 0, alpha: 0.1)
    }
    
    static var black87: UIColor {
        return UIColor.from(red: 0, green: 0, blue: 0, alpha: 0.87)
    }
    
    static var blue37: UIColor {
        return UIColor.from(red: 117, green: 155, blue: 250, alpha: 0.37)
    }
    
    static var blue132: UIColor {
        return  UIColor.from(red: 132, green: 203, blue: 200)
    }
    
    static var lightGrey247: UIColor {
        return  UIColor.from(red: 247, green: 247, blue: 247)
    }
    
    static var lightGrey240: UIColor {
        return  UIColor.from(red: 240, green: 240, blue: 240)
    }
}
