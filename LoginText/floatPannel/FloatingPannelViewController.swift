//
//  FloatingPannelViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//
//參考。https://github.com/kelvinfok/floating-panel-demo/blob/main/floating-panel-demo/ViewController.swift
// https://github.com/scenee/FloatingPanel

import UIKit
import FloatingPanel


class FloatingPannelViewController: UIViewController, FloatingPanelControllerDelegate {
    
    @IBOutlet weak private var mTextLabel: UILabel!
    private let floatingViewController: FloatingPanelController = FloatingPanelController()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        floatingViewController.delegate = self
        let _floatingVC: FloatingPannelItemViewController = FloatingPannelItemViewController()
        _floatingVC.delegate = self
        floatingViewController.set(contentViewController: _floatingVC)
        floatingViewController.isRemovalInteractionEnabled = false
        floatingViewController.addPanel(toParent: self)
        floatingViewController.hide(animated: true)
    }
    
    
    @IBAction func onClickButtonHandler(_ sender: UIButton) {
        switch floatingViewController.state {
        case .half:
            floatingViewController.move(to: .full, animated: true)
        case .hidden:
            floatingViewController.move(to: .tip, animated: true)
        case .tip:
            floatingViewController.move(to: .half, animated: true)
        default: break
        }
        print("我有按到")
    }

    
    // MARK: - FloatingPanelControllerDelegate
    func floatingPanelDidMove(_ fpc: FloatingPanelController) {
        print(fpc.state)
        print("確認fpc高度:\(floatingViewController.surfaceLocation)")
    }
    
}

extension FloatingPannelViewController: FloatingPannelItemViewControllerDelegate {
    func floatingPannelItemViewController(text: String) {
        mTextLabel.text = text
    }
    
    func floatingPannelItemViewController(clickClose view: UIViewController) {
        floatingViewController.hide(animated: true)
    }
    
}
