//
//  Extension+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit

/// 導航返回協議
@objc protocol NavigationProtocol {
    /// 導航將要返回方法
    ///
    /// - Returns: true: 返回上一界面， false: 禁止返回
    @objc optional func navigationShouldPopMethod() -> Bool
}

extension UIViewController: NavigationProtocol {
    func navigationShouldPopMethod() -> Bool {
        return true
    }
}

extension UINavigationController: UINavigationBarDelegate, UIGestureRecognizerDelegate {

    public func navigationBar(_ navigationBar: UINavigationBar, shouldPop item: UINavigationItem) -> Bool {
        if let items = navigationBar.items {
            if viewControllers.count < (items.count) {
                return true
            }
        }

        var shouldPop = false
        let vc: UIViewController = topViewController!
        if vc.responds(to: #selector(navigationShouldPopMethod)) {
            shouldPop = vc.navigationShouldPopMethod()
        }
        if shouldPop {
            DispatchQueue.main.async {
                self.popViewController(animated: true)
            }
        } else {
            for subview in navigationBar.subviews {
                if 0.0 < subview.alpha && subview.alpha < 1.0 {
                    UIView.animate(withDuration: 0.25) {
                        subview.alpha = 1.0
                    }
                }
            }
        }
        return false
    }

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        print("gestureRecognizerShouldBegin")
        if children.count == 1 {
            return false
        } else {
            if topViewController?.responds(to: #selector(navigationShouldPopMethod)) != nil {
                return topViewController!.navigationShouldPopMethod()
            }
            return true
        }
    }
}

extension UIButton {

    func setMutiBorderRoundingCorners(_ view: UIView, rectCorner aRectCorner: UIRectCorner, corner aCorner: CGFloat) {

        let maskPath = UIBezierPath.init(roundedRect: view.bounds, byRoundingCorners: aRectCorner, cornerRadii: CGSize(width: aCorner, height: aCorner))

        let maskLayer = CAShapeLayer()

        maskLayer.frame = view.bounds
        maskLayer.path = maskPath.cgPath
        view.layer.mask = maskLayer

    }

}

extension UIStackView {

    func removeFirstArrangedView() {
        for item in arrangedSubviews {
            removeArrangedSubview(item)
            item.removeFromSuperview()
            break
        }
    }

    func removeView(_ reomveView: UIView) {
        for item in arrangedSubviews {
            if item == reomveView {
                removeArrangedSubview(item)
                item.removeFromSuperview()
                break
            }
        }
    }

    func removeAllArrangedView() {

        let removedSubviews = arrangedSubviews.reduce([]) { (allSubviews, subview) -> [UIView] in
            self.removeArrangedSubview(subview)
            return allSubviews + [subview]
        }

        // Deactivate all constraints
        NSLayoutConstraint.deactivate(removedSubviews.flatMap({ $0.constraints }))

        // Remove the views from self
        removedSubviews.forEach({ $0.removeFromSuperview() })
    }
}

extension Array {
    func stringToInt() -> [Int] {
        var items: [Int] = []
        for _item in self {
            if let _str =  _item as? String {
                items.append(Int(_str) ?? 0)
            }
        }
        return items
    }
    /// bit:單位(歲/位...等等)
    func intToString(bit:String = "") -> [String] {
        var items: [String] = []
        for _item in self {
            if let _int =  _item as? Int {
                items.append("\(_int)\(bit)")
            }
        }
        return items
    }
    
}

extension Array where Element: Hashable {
    /// 濾掉重複
    func removeDuplicateElement() -> [Element] {
        var elementSet = Set<Element>()
        return filter {
            elementSet.update(with: $0) == nil
        }
    }
}
