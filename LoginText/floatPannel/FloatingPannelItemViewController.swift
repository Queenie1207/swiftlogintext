//
//  FloatingPannelItemViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit
import FloatingPanel
protocol FloatingPannelItemViewControllerDelegate: AnyObject {
    func floatingPannelItemViewController(text: String)
    func floatingPannelItemViewController(clickClose view: UIViewController)
}

class FloatingPannelItemViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    private var learingList: [learningViewModel] = []
    @IBOutlet weak private var mTableView: UITableView!
    
    weak var delegate: FloatingPannelItemViewControllerDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        learingList.append(learningViewModel(learningType: .keyChainWithAPI, text: "keyChainSwift使用大神Api"))
        learingList.append(learningViewModel(learningType: .keyChainGroup, text: "keyChain原生api使另一個app可接收同資料"))
        learingList.append(learningViewModel(learningType: .floatingPannel, text: "floatingPannel 三段式展開buttomActionSheet"))
        learingList.append(learningViewModel(learningType: .sheetPresentationController, text: "sheetPresentationController"))
        learingList.append(learningViewModel(learningType: .floatingPannel, text: "showToast"))
        learingList.append(learningViewModel(learningType: .TTGSnackBar, text: "TTGSnackBar"))
        learingList.append(learningViewModel(learningType: .materialSnackbar, text: "materialSnackbar"))
        learingList.append(learningViewModel(learningType: .swiftUILearning, text: "swiftUILearning"))
        mTableView.registerCell(SwiftLearningTableViewCell.self)

        // Do any additional setup after loading the view.
    }
    
    @IBAction func onClickCloseButtonHandler(_ sender: UIButton) {
        delegate?.floatingPannelItemViewController(clickClose: self)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return learingList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let _cell: SwiftLearningTableViewCell = tableView.dequeueReusableCell(for: indexPath)
        _cell.setText(viewModel: learingList[indexPath.row])
        return _cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: false)
        switch learingList[indexPath.row].learningType {
        case .keyChainWithAPI:
            delegate?.floatingPannelItemViewController(text: learingList[indexPath.row].text)
        case .keyChainGroup:
            delegate?.floatingPannelItemViewController(text: learingList[indexPath.row].text)
        case .floatingPannel:
            delegate?.floatingPannelItemViewController(text: learingList[indexPath.row].text)
        case .showToast:
            delegate?.floatingPannelItemViewController(text: learingList[indexPath.row].text)
        case .sheetPresentationController:
            delegate?.floatingPannelItemViewController(text: learingList[indexPath.row].text)
        case .TTGSnackBar:
            delegate?.floatingPannelItemViewController(text: learingList[indexPath.row].text)
        case .materialSnackbar:
            delegate?.floatingPannelItemViewController(text: learingList[indexPath.row].text)
        case .swiftUILearning:
            print("swiftUI")
        }
    }

}
