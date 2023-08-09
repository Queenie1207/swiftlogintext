////
////  GroupGuestThemeView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by roja on 2019/5/9.
////  Copyright © 2019 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//protocol GroupGuestThemeViewDelegate: AnyObject {
//    func groupGuestThemeView(bikeSkill view: GroupGuestThemeBikeView)
//    func groupGuestThemeView(bikeRidingEx view: GroupGuestThemeBikeView, msg: String)
//    func groupGuestThemeView(golfDrive view: GroupGuestThemeGolfView)
//    func groupGuestThemeView(cruiseWheelchair view: GroupGuestThemeCruiseView)
//    func groupGuestThemeView(skiActivity view: GroupGuestThemeSkiView)
//    func groupGuestThemeView(skiLevel view: GroupGuestThemeSkiView)
//    func groupGuestThemeView(didEdit view: GroupGuestThemeView)
//}
//
//class GroupGuestThemeView: UIView {
//    enum GroupGuestThemeViewText: LocalText {
//        var prefix: String { return "GroupGuestThemeViewText" }
//        /// 職能分級 - %@級
//        case themeLevel
//        /// 開球時段
//        case driveTime
//        /// 未選擇開球時間
//        case driveTimeNeedSelect
//        /// 輪椅
//        case wheelchair
//        /// 滑雪級數 - %@級
//        case skiLevel
//        /// 級數
//        case itemLevel
//        /// 腳掌長度
//        case footLength
//    }
//
//    class func create(_ mode: GroupGuestViewController.ThemeMode) -> GroupGuestThemeView? {
//        let _view: GroupGuestThemeView?
//        switch mode {
//        case .none:
//            _view = nil
//        case .bike:
//            _view = GroupGuestThemeBikeView.create()
//        case .golf:
//            _view = GroupGuestThemeGolfView.create()
//        case .cruise:
//            _view = GroupGuestThemeCruiseView.create()
//        case .ski:
//            _view = GroupGuestThemeSkiView.create()
//        }
//        return _view
//    }
//    
//    private(set) var guestModel: TourGuestViewModel?
//    
//    weak var delegate: GroupGuestThemeViewDelegate?
//    
//    override func awakeFromNib() {
//        super.awakeFromNib()
//        addTarget()
//    }
//    
//    func setData(guestModel: TourGuestViewModel) {
//        self.guestModel = guestModel
//    }
//    
//    func addTarget() {}
//    
//    @objc func onTextFieldEditingDidEndHandler(_ sender: LTTextField) {
//        sender.error = nil
//    }
//    
//    @objc func onGuestItemViewHandler(_ sender: UIButton) {
//        self.endEditing(true)
//        self.superview?.endEditing(true)
//    }
//    
//    func validate() -> String? {
//        return nil
//    }
//}
