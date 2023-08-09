//
//  SwiftLearningTableViewController.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit
import SwiftUI

class SwiftLearningTableViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    @IBOutlet weak private var mTableView: UITableView!
    private var learingList: [learningViewModel] = []
    private var learingListViewModel: [SwiftUITestingModel] = [
        SwiftUITestingModel(id: 1, name: "A"),
        SwiftUITestingModel(id: 2, name: "B"),
        SwiftUITestingModel(id: 3, name: "C"),
        SwiftUITestingModel(id: 4, name: "D"),
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "學習首頁"
//        mTableView.register(UINib(nibName: "\(SwiftLearningTableViewCell.self)", bundle: nil), forCellReuseIdentifier: "\(SwiftLearningTableViewCell.self)")
        learingList.append(learningViewModel(learningType: .keyChainWithAPI, text: "keyChainSwift使用大神Api"))
        learingList.append(learningViewModel(learningType: .keyChainGroup, text: "keyChain原生api使另一個app可接收同資料"))
        learingList.append(learningViewModel(learningType: .floatingPannel, text: "floatingPannel 三段式展開buttomActionSheet"))
        learingList.append(learningViewModel(learningType: .sheetPresentationController, text: "sheetPresentationController"))
        learingList.append(learningViewModel(learningType: .showToast, text: "showToast"))
        learingList.append(learningViewModel(learningType: .TTGSnackBar, text: "TTGSnackBar"))
        learingList.append(learningViewModel(learningType: .materialSnackbar, text: "materialSnackbar"))
        learingList.append(learningViewModel(learningType: .swiftUILearning, text: "swiftUILearning"))

        
        
        mTableView.registerCell(SwiftLearningTableViewCell.self)
        // Do any additional setup after loading the view.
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
            self.navigationController?.pushViewController(ViewController(), animated: true)
        case .keyChainGroup:
            self.navigationController?.pushViewController(KeychainGroup(), animated: true)
        case .floatingPannel:
            self.navigationController?.pushViewController(FloatingPannelViewController(), animated: true)
        case .showToast:
            self.navigationController?.pushViewController(ShowToastViewController(), animated: true)
        case .sheetPresentationController:
            self.navigationController?.pushViewController(SheetPresentationViewController(), animated: true)
        case .TTGSnackBar:
            self.navigationController?.pushViewController(TTGSnackbarViewController(), animated: true)
            print("1233")
        case .materialSnackbar:
            self.navigationController?.pushViewController(MaterialSnackBarViewController(), animated: true)
        case .swiftUILearning:
            let vc = UIHostingController(rootView: SwiftUIView(learningList: learingListViewModel))
            self.navigationController?.pushViewController(vc, animated: true)
//            present(vc, animated: true)
            print("swiftUI")
        }
    }
    
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
