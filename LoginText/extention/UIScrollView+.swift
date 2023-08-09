//
//  UIScrollView+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit

extension UIScrollView {

    func addKeyboardEvents() {
        NotificationCenter.default.addObserver(self, selector: #selector(self.onKeyboardWillChangeFrameHandler(_:)), name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.onKeyboardWillHideHandler(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.onTextFieldTextDidBeginEditingHandler), name: UITextField.textDidBeginEditingNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.onTextViewTextDidBeginEditingHandler), name: UITextView.textDidBeginEditingNotification, object: nil)
    }

    func removeKeyboardEvents() {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UITextField.textDidBeginEditingNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UITextView.textDidBeginEditingNotification, object: nil)
    }

    @objc private func onKeyboardWillChangeFrameHandler(_ aNotification: Notification) {
        let _info: [AnyHashable: Any] = aNotification.userInfo!
        let _keyboardAnimationDuration: Double            = _info[UIResponder.keyboardAnimationDurationUserInfoKey] as! Double
        let _KeyboardAnimationCurve: UInt              = (_info[UIResponder.keyboardAnimationCurveUserInfoKey] as! NSValue) as! UInt
        let _keyboardEndRect: CGRect            = (_info[UIResponder.keyboardFrameEndUserInfoKey] as! NSValue).cgRectValue

        if self.contentInset.bottom != _keyboardEndRect.height {
            UIView.animate(withDuration: _keyboardAnimationDuration, delay: 0.0, options: UIView.AnimationOptions(rawValue: _KeyboardAnimationCurve), animations: {
                self.contentInset.bottom = _keyboardEndRect.height
            }, completion: nil)
            DispatchQueue.main.async(execute: {
                self.updateContentOffset(false, aDuration: _keyboardAnimationDuration, aCurve: _KeyboardAnimationCurve)
            })
        }
    }

    @objc private func onKeyboardWillHideHandler(_ aNotification: Notification) {
        let _info: [AnyHashable: Any] = aNotification.userInfo!
        let _keyboardAnimationDuration: Double            = _info[UIResponder.keyboardAnimationDurationUserInfoKey] as! Double
        let _KeyboardAnimationCurve: UInt              = (_info[UIResponder.keyboardAnimationCurveUserInfoKey] as! NSValue) as! UInt

        UIView.animate(withDuration: _keyboardAnimationDuration, delay: 0.0, options: UIView.AnimationOptions(rawValue: _KeyboardAnimationCurve), animations: {
            self.contentInset.bottom = 0.0
        }, completion: nil)
    }

    @objc private func onTextFieldTextDidBeginEditingHandler() {
        DispatchQueue.main.async(execute: {
            self.updateContentOffset(true)
        })
    }

    @objc private func onTextViewTextDidBeginEditingHandler() {
        DispatchQueue.main.async(execute: {
            self.updateContentOffset(true)
        })
    }

    open override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        if let _firstResponder: UIView = self.findFirstResponceView(self) {
            _firstResponder.resignFirstResponder()
        }
    }

    private func updateContentOffset(_ aAnimated: Bool, aDuration: Double? = nil, aCurve: UInt? = nil) {
        if let _firstResponder: UIView = self.findFirstResponceView(self) {
            let _actualHeight: CGFloat = self.frame.height - self.contentInset.bottom
            let _firstView: CGRect  = _firstResponder.convert((_firstResponder.bounds), to: self)
            var _firstY: CGFloat = _firstView.origin.y - (_actualHeight / 2.0)

            if _firstY <= 0.0 || (self.contentSize.height - _actualHeight) <= 0.0 {
                _firstY = 0.0
            } else if _firstY >= (self.contentSize.height - _actualHeight) && (self.contentSize.height - _actualHeight) > 0.0 {
                _firstY = self.contentSize.height - _actualHeight
            }

            if aAnimated == true {
                self.setContentOffset(CGPoint(x: self.contentOffset.x, y: _firstY), animated: true)
            } else {
                UIView.animate(withDuration: aDuration ?? 0, delay: 0.0, options: UIView.AnimationOptions(rawValue: aCurve ?? 0), animations: {
                    self.setContentOffset(CGPoint(x: self.contentOffset.x, y: _firstY), animated: false)
                }, completion: nil)
            }
        }
    }
    private func findFirstResponceView(_ aView: UIView) -> UIView? {
        var _result: UIView?
        if aView.isFirstResponder {
            _result = aView
        } else {
            for _subView in aView.subviews {
                if let _firstView: UIView = findFirstResponceView(_subView) {
                    _result = _firstView
                    break
                }
            }
        }
        return _result
    }

}

