////
////  LTPhoneCountryCodeViewController.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by Emp-210204 on 2023/6/2.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//class LTPhoneCountryCodeViewController: LTViewController {
//    @IBOutlet private weak var mTableView: UITableView!
//    @IBOutlet private var mBGView: UIView!
//
//    private let mViewModel: LTPhoneCountryViewModel = LTPhoneCountryViewModel()
//    weak var delegate: LTPhoneTextFieldDelegate?
//
//    var completion: ((_ phoneCodeModel: LTPhoneCountryDetailViewModel) -> Void)? = nil
//    init(aModel: LTPhoneCountryDetailViewModel) {
//        super.init(nibName: nil, bundle: nil)
//        mViewModel.setPhoneCountryViewModel(selectViewModel: aModel)
//    }
//
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
//    override func viewDidAppear(_ animated: Bool) {
//        super.viewDidAppear(animated)
//        UIView.animate(withDuration: -0.1) {
//            self.mBGView.backgroundColor = UIColor.black.withAlphaComponent(0.27)
//        }
//    }
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        initView()
//    }
//
//    private func initView() {
//        mTableView.registerCell(LTPhoneCountryCodeCell.self)
//        mTableView.sectionIndexColor = UIColor.black
//        mTableView.sectionIndexTrackingBackgroundColor = .white
//        mTableView.sectionIndexBackgroundColor = .white
//        mTableView.reloadData()
//    }
//
//    private func closeView() {
//        UIView.animate(withDuration: -0.1, animations: {
//            self.mBGView.backgroundColor = UIColor.clear
//
//        }) { (_) in
//            self.close(animated: true)
//        }
//    }
//
//    @IBAction private func onCloseViewHandler(_ sender: Any) {
//        closeView()
//    }
//}
//
//extension LTPhoneCountryCodeViewController: UITableViewDelegate, UITableViewDataSource {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return mViewModel.phoneCodes[section].countryCodes.count
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell: LTPhoneCountryCodeCell = tableView.dequeueReusableCell(for: indexPath)
//        cell.selectionStyle = .none
//        cell.setCountryData(mViewModel.phoneCodes[indexPath.section].countryCodes[indexPath.row])
//        let _countryCode: LTPhoneCountryDetailViewModel = mViewModel.phoneCodes[indexPath.section].countryCodes[indexPath.row]
//        if _countryCode.cName == mViewModel.selectPhoneCodeViewModel.cName && _countryCode.countryNum == mViewModel.selectPhoneCodeViewModel.countryNum {
//            cell.setTitleRedColor()
//        }
//        return cell
//    }
//
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        let didSelectItem: LTPhoneCountryDetailViewModel = mViewModel.phoneCodes[indexPath.section].countryCodes[indexPath.row]
//        completion?(didSelectItem)
//        closeView()
//    }
//
//    func sectionIndexTitles(for tableView: UITableView) -> [String]? {
//        // 自定義索引標題的字體顏色和大小
//        var titles: [String] = mViewModel.phoneCodes.map({ $0.sectionIndexTitle })
//        return titles
//    }
//
//    func numberOfSections(in tableView: UITableView) -> Int {
//        return mViewModel.phoneCodes.count
//    }
//
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//        let headerView: UIView = UIView()
//        headerView.backgroundColor = .white
//        let titleLabel: UILabel = UILabel(frame: CGRect(x: 20, y: 0, width: tableView.frame.width - 40, height: 38))
//        titleLabel.text = mViewModel.phoneCodes[section].title
//        titleLabel.font = UIFont.boldSystemFont(ofSize: 16)
////        UIFont.systemFont(ofSize: 16)
//        titleLabel.textColor = .black
//        headerView.addSubview(titleLabel)
//        return headerView
//    }
//
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//        return 38
//    }
//
//    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
//        return 8
//    }
//}
