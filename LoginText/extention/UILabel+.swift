//
//  UILabel+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit

extension UILabel {

    func addAccent(pattern: String, color: UIColor) {
        // String
        let strings = [attributedText?.string, text].compactMap { $0 }
        guard let string = strings.first else { return }

        // Ranges
        var nsRanges: [NSRange] = []

        // Add Color
        let attributedString = attributedText != nil ? NSMutableAttributedString(attributedString: attributedText!) : NSMutableAttributedString(string: string)

        for text in pattern {
            let textNsRanges = string.nsRanges(of: String(text), options: [.literal])
            nsRanges += textNsRanges
        }

        for nsRange in nsRanges {
            attributedString.addAttributes([.foregroundColor: color], range: nsRange)
        }

        // Set
        attributedText = attributedString
    }

    func addAccent(pattern: String, color: UIColor, font: UIFont) {
        // String
        let strings = [attributedText?.string, text].compactMap { $0 }
        guard let string = strings.first else { return }

        // Ranges
        let nsRanges = string.nsRanges(of: pattern, options: [.literal])
        if nsRanges.count == 0 { return }

        // Add Color
        let attributedString = attributedText != nil
            ? NSMutableAttributedString(attributedString: attributedText!)
            : NSMutableAttributedString(string: string)

        for nsRange in nsRanges {
            attributedString.addAttributes([.foregroundColor: color, .font: font], range: nsRange)
        }

        // Set
        attributedText = attributedString
    }

    func getSizeToFit(_ rect: CGRect, _ font: UIFont) -> CGSize {
        let text: String = self.text ?? ""
        let label = UILabel()
        label.frame = rect
        label.text = text
        label.font = font
        label.numberOfLines = 0
        label.sizeToFit()
        return label.frame.size
    }

    func makeOutLine(oulineColor: UIColor, foregroundColor: UIColor) {
        let strokeTextAttributes = [
            NSAttributedString.Key.strokeColor: oulineColor,
            NSAttributedString.Key.foregroundColor: foregroundColor,
            NSAttributedString.Key.strokeWidth: -4.0,
            NSAttributedString.Key.font: self.font!
            ] as [NSAttributedString.Key: Any]
        self.attributedText = NSMutableAttributedString(string: self.text ?? "", attributes: strokeTextAttributes)
    }

    func underline() {
        if let textString = self.text {
            let attributedString = NSMutableAttributedString(string: textString)
            attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: attributedString.length))
            attributedText = attributedString
        }
    }

    func strikethrough(_ strPrice: String) {
        let attributeString: NSMutableAttributedString =  NSMutableAttributedString(string: strPrice)
        attributeString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: 2, range: NSRange(location: 0, length: attributeString.length))
        self.attributedText = attributeString
    }

    /// 增加字距, 預設 0.36
    func addCharacterSpacing(kernValue: Double = 0.36) {
        if let labelText = text, labelText.count > 0 {
          let attributedString = NSMutableAttributedString(string: labelText)
            attributedString.addAttribute(NSAttributedString.Key.kern, value: kernValue, range: NSRange(location: 0, length: attributedString.length - 1))
          attributedText = attributedString
        }
      }
}

extension UITextView {
    func defaultLinkStyle(textColor: UIColor = .black, underLineColor: UIColor = .black, font: UIFont = UIFont.systemFont(ofSize: 30)) {
        let underLineStyle = NSUnderlineStyle.single.rawValue
        let dic: [NSAttributedString.Key: Any] = [
            NSAttributedString.Key(rawValue: NSAttributedString.Key.foregroundColor.rawValue): textColor,
            NSAttributedString.Key(rawValue: NSAttributedString.Key.underlineStyle.rawValue): underLineStyle,
            NSAttributedString.Key(rawValue: NSAttributedString.Key.underlineColor.rawValue): underLineColor,
            NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue): font
        ]
        self.linkTextAttributes = dic
    }
}
