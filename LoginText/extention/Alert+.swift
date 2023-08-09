//
//  Alert+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/23.
//

import UIKit

open class LTAlert {

    public enum Style: Int {

        case actionSheet
        case alert

        var describe: UIAlertController.Style {
            switch self {
            case .actionSheet:
                return .actionSheet
            case .alert:
                return .alert
            }
        }

    }

    public static func show(style aStyle: LTAlert.Style,
                            vc aVC: UIViewController,
                            title aTitle: String? = nil,
                            message aMessage: String? = nil,
                            cancel aCancel: String? = nil,
                            others aOthers: [LTAlertAction.Button]? = nil,
                            handler aHandler: ((LTAlertAction) -> Void)? = nil) {

        let _alertController: UIAlertController = UIAlertController(title: aTitle, message: aMessage, preferredStyle: aStyle.describe)
        if let _cancel: String = aCancel {
            let _cancelAction: UIAlertAction = UIAlertAction(index: 0, title: _cancel, style: .cancel, handler: aHandler)
            _alertController.addAction(_cancelAction)
        }
        if aMessage?.isHtmlValue == true {
            let paraph = NSMutableParagraphStyle()
            paraph.alignment = .center
            let newContent = NSMutableAttributedString(attributedString: aMessage?.htmlTo16AttributedString ?? NSAttributedString(string: aMessage ?? ""))
            newContent.addAttribute(NSAttributedString.Key.paragraphStyle, value: paraph, range: NSRange.init(location: 0, length: newContent.string.count))
            print("有HTML標籤 所以要顯示!!")
            _alertController.setValue(newContent, forKey: "attributedMessage")
        }

        if let _others: [LTAlertAction.Button] = aOthers {
            for (_index, _alertStyle) in _others.enumerated() {
                let _otherAction: UIAlertAction = UIAlertAction(index: _index + 1, title: _alertStyle.title, style: _alertStyle.style, handler: aHandler)
//                if _alertStyle.title == Alert.ButtonText.deleteSelect.text {
//                    _otherAction.setValue(UIColor.strawberry, forKey: "titleTextColor")
//                }
                _alertController.addAction(_otherAction)
            }
        }
        aVC.present(_alertController, animated: true, completion: nil)
    }

    public static func showAlert(vc aVC: UIViewController,
                                 title aTitle: String? = nil,
                                 message aMessage: String? = nil,
                                 cancel aCancel: String? = nil,
                                 others aOthers: [LTAlertAction.Button]? = nil,
                                 handler aHandler: ((LTAlertAction) -> Void)? = nil) {
        // MARK:-211124 kuo 檢查現在的頁面是不是 Alert 要顯示的那頁(aVC)
//        if let _rootVC = UIApplication.shared.keyWindow?.rootViewController {
//            if let _mainTabBarController = _rootVC.presentedViewController as? MainTabBarController {
//                if let _vc = _mainTabBarController.selectedViewController as? LTNavigationController {
//                    if let _presented = _vc.presentedViewController,_presented == aVC {
//                        LTAlert.show(style: .alert, vc: _presented, title: aTitle, message: aMessage, cancel: aCancel, others: aOthers, handler: aHandler)
//
//                    }else{
//                        if _vc.viewControllers.last == aVC {
//                            LTAlert.show(style: .alert, vc: aVC, title: aTitle, message: aMessage, cancel: aCancel, others: aOthers, handler: aHandler)
//                        }
//                    }
//                }
//            }else if let _mainTabBarController =  _rootVC as? MainTabBarController{
//                if let _vc = _mainTabBarController.selectedViewController as? LTNavigationController {
//                    if let _presented = _vc.presentedViewController {
//                        LTAlert.show(style: .alert, vc: _presented, title: aTitle, message: aMessage, cancel: aCancel, others: aOthers, handler: aHandler)
//
//                    }else{
//                        if _vc.viewControllers.last == aVC {
//                            LTAlert.show(style: .alert, vc: aVC, title: aTitle, message: aMessage, cancel: aCancel, others: aOthers, handler: aHandler)
//                        }
//                    }
//                }
//            }else{
//                LTAlert.show(style: .alert, vc: aVC, title: aTitle, message: aMessage, cancel: aCancel, others: aOthers, handler: aHandler)
//            }
//        }
        LTAlert.show(style: .alert, vc: aVC, title: aTitle, message: aMessage, cancel: aCancel, others: aOthers, handler: aHandler)

    }
    /// showDefault: true -> 20筆以上出現非原生 20筆以內出現原生 false 不管幾筆，都非原生顯示
//    static func showActionSheet(vc aVC: LTViewController,
//                                       title aTitle: String? = nil,
//                                       message aMessage: String? = nil,
//                                       cancel aCancel: String? = nil,
//                                       others aOthers: [LTAlertAction.Button]? = nil,
//                                       showDefault: Bool = true,
//                                       handler aHandler: ((LTAlertAction) -> Void)? = nil) {
//
//        if let others = aOthers, others.count >= 20 || showDefault == false {
//            let searchViewModel: LTSearchViewModel = LTSearchViewModel(title: aTitle ?? "", placeholder: aMessage ?? "", actionBtnList: aOthers ?? [])
//            let searchController: LTSearchController = LTSearchController(searchViewModel)
//            searchController.callbackByAlertAction = aHandler
//            let navVC: UINavigationController = UINavigationController(rootViewController: searchController)
//            if #available(iOS 15.0, *) {
//                navVC.modalPresentationStyle = .pageSheet
//                if let sheet = navVC.sheetPresentationController {
//                    sheet.detents = [.medium(), .large()]
//                }
//            }
//            aVC.openWithPresent(navVC, animated: true)
//        } else {
//            LTAlert.show(style: .actionSheet, vc: aVC, title: aTitle, message: aMessage, cancel: aCancel, others: aOthers, handler: aHandler)
//        }
//    }

    public static func showAlertWithTextField(vc aVC: UIViewController,
                                                  title aTitle: String? = nil,
                                                  message aMessage: String? = nil,
                                                  cancel aCancel: String? = nil,
                                                  sure aSure: String? = nil,
                                                  textFieldText aText: String? = nil,
                                                  placeholder aPlaceholder: String? = nil,
                                                  isGroup: Bool = false,
                                                  handler aHandler: ((LTAlertAction) -> Void)? = nil,
                                                  textFieldHandler aTextFieldHandler:((_ text: String) -> Void)? = nil) {

        let _alertController: UIAlertController = UIAlertController(title: aTitle, message: aMessage, preferredStyle: .alert)
        if let _cancel: String = aCancel {
            let _cancelAction: UIAlertAction = UIAlertAction(index: 0, title: _cancel, style: .cancel, handler: aHandler)
            _alertController.addAction(_cancelAction)
        }

        if let _sure: String = aSure {
            let _sureAction: UIAlertAction = UIAlertAction(title: _sure, style: .default) { (_: UIAlertAction) in
                let _alertAction: LTAlertAction = LTAlertAction()
                _alertAction.index = 1
                _alertAction.title = _sure
                _alertAction.style = .default
                
                if isGroup {
                    if let text = _alertController.textFields?.first?.text, text != "" {
                        print("卡片控制: \(text)")
                        aTextFieldHandler?(text)
                    }
                } else {
                    if let text = _alertController.textFields?.first?.text, text != "" {
                        aTextFieldHandler?(text)
                    } else {
                        aHandler?(_alertAction)
                    }
                }

                
                aHandler?(_alertAction)
            }
            _alertController.addAction(_sureAction)
        }

        _alertController.addTextField { (textField) in
            textField.text = aText
            textField.placeholder = aPlaceholder
            textField.clearButtonMode = .whileEditing
            if isGroup {
                textField.keyboardType = .asciiCapable
                textField.autocapitalizationType = .allCharacters
                textField.addTarget(_alertController, action: #selector(_alertController.groupTextChange), for: .editingChanged)
            } else {
                textField.addTarget(_alertController, action: #selector(_alertController.textDidChange), for: .editingChanged)
            }
        }
        aVC.present(_alertController, animated: true, completion: nil)
    }

}


open class LTAlertAction {

    public enum Style: Int {

        case `default`
        case cancel
        case destructive

        var describe: UIAlertAction.Style {
            switch self {
            case .default:
                return .default
            case .cancel:
                return .cancel
            case .destructive:
                return .destructive
            }
        }

    }

    public enum Button {

        case `default`(_ title: String)
        case destructive(_ title: String)

        var title: String {
            return describe.title
        }

        var style: LTAlertAction.Style {
            return describe.style
        }

        var describe: (title: String, style: LTAlertAction.Style) {
            switch self {
            case .default(let title):
                return (title, .default)
            case .destructive(let title):
                return (title, .destructive)
            }
        }
    }

    open var index: Int                 = Int()
    open var title: String              = String()
    open var style: LTAlertAction.Style = .default

}

extension UIAlertController {

    @objc func textDidChange(_ textField: UITextField) {
        // 替換後的字串(過濾非英數)
        let replaceStr: String? = textField.text?.pregReplace(pattern: "[^A-Za-z0-9]", with: "")
        textField.text = replaceStr?.uppercased().trimmingCharacters(in: .whitespaces)
    }
    
    @objc func groupTextChange(_ textField: UITextField) {
        textField.maxRangPrePregReplaceOfChiness(6, pattern: "[^A-Za-z0-9]")
    }
}

public extension UIAlertAction.Style {

    var describe: LTAlertAction.Style {
        switch self {
        case .default:
            return .default
        case .cancel:
            return .cancel
        case .destructive:
            return .destructive
        }
    }

}

public extension UIAlertAction {

    convenience init(index aIndex: Int, title aTitle: String?, style aStyle: LTAlertAction.Style, handler aHandler: ((LTAlertAction) -> Void)?) {
        self.init(title: aTitle, style: aStyle.describe) { (aAlertAction: UIAlertAction) in
            let _alertAction: LTAlertAction = LTAlertAction()
            _alertAction.index = aIndex
            _alertAction.title = aAlertAction.title!
            _alertAction.style = aAlertAction.style.describe
            aHandler?(_alertAction)
        }
    }

}

