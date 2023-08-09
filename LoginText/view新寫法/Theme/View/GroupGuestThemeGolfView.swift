////
////  GroupGuestThemeGolfView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by roja on 2019/5/11.
////  Copyright © 2019 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//class GroupGuestThemeGolfView: GroupGuestThemeView {
//    class func create() -> GroupGuestThemeGolfView {
//        let _view: GroupGuestThemeGolfView = UINib(nibName: "GroupGuestThemeGolfView", bundle: nil).instantiate(withOwner: nil, options: nil)[0] as! GroupGuestThemeGolfView
//        return _view
//    }
//    
//    @IBOutlet weak private var mDriveItemView: LTGuestItemView!
//    @IBOutlet weak private var mBallToolButton: UIButton!
//    @IBOutlet weak private var mCartsButton: UIButton!
//    @IBOutlet weak private var mCaddieButton: UIButton!
//    @IBOutlet weak private var mGuideButton: UIButton!
//    
//    override func setData(guestModel: TourGuestViewModel) {
//        super.setData(guestModel: guestModel)
//        
//        if let _driveTime: Int = guestModel.tempGolfData.driveTime {
//            switch _driveTime {
//            case 1:
//                mDriveItemView.title = GroupGuestThemeViewText.driveTime.text + " - 06:00 ~ 08:00"
//            case 2:
//                mDriveItemView.title = GroupGuestThemeViewText.driveTime.text + " - 08:00 ~ 10:00"
//            case 3:
//                mDriveItemView.title = GroupGuestThemeViewText.driveTime.text + " - 10:00 ~ 12:00"
//            case 4:
//                mDriveItemView.title = GroupGuestThemeViewText.driveTime.text + " - 12:00 ~ 14:00"
//            default:
//                mDriveItemView.title = nil
//            }
//        } else {
//            mDriveItemView.title = nil
//        }
//        mBallToolButton.isSelected = guestModel.tempGolfData.isBallTool ?? false
//        mCartsButton.isSelected = guestModel.tempGolfData.isCarts ?? false
//        mCaddieButton.isSelected = guestModel.tempGolfData.isCaddie ?? false
//        mGuideButton.isSelected = guestModel.tempGolfData.isGuide ?? false
//        updateBtn()
//    }
//    
//    private func updateBtn() {
//        if mBallToolButton.isSelected {
//            mBallToolButton.backgroundColor = UIColor.red255
//        }
//        if mCartsButton.isSelected {
//            mCartsButton.backgroundColor = UIColor.red255
//        }
//        if mCaddieButton.isSelected {
//            mCaddieButton.backgroundColor = UIColor.red255
//        }
//        if mGuideButton.isSelected {
//            mGuideButton.backgroundColor = UIColor.red255
//        }
//    }
//    
//    override func addTarget() {
//        super.addTarget()
//        mDriveItemView.delegate = self
//        mBallToolButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//        mCartsButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//        mCaddieButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//        mGuideButton.addTarget(self, action: #selector(onOtherButtonHandler(_:)), for: .touchUpInside)
//    }
//    
//    override func validate() -> String? {
//        if let error: String = super.validate() {
//            return error
//        }
//        if mDriveItemView.title == nil {
//            let _error: String = GroupGuestThemeViewText.driveTime.text + Alert.MessageText.unselected.text
//            return _error
//        }
//        return nil
//    }
//    
//    @objc private func onOtherButtonHandler(_ sender: UIButton) {
//        delegate?.groupGuestThemeView(didEdit: self)
//        sender.isSelected = !sender.isSelected
//        if sender.isSelected == false {
//            sender.backgroundColor = UIColor.vacBackground
//            sender.setTitleColor(UIColor.black.withAlphaComponent(0.87), for: UIControl.State.normal)
//        } else {
//            sender.backgroundColor = UIColor.red255
//            sender.setTitleColor(UIColor.white, for: UIControl.State.normal)
//        }
//        switch sender {
//        case mBallToolButton:
//            guestModel?.tempGolfData.isBallTool = sender.isSelected
//        case mCartsButton:
//            guestModel?.tempGolfData.isCarts = sender.isSelected
//        case mCaddieButton:
//            guestModel?.tempGolfData.isCaddie = sender.isSelected
//        case mGuideButton:
//            guestModel?.tempGolfData.isGuide = sender.isSelected
//        default:
//            break
//        }
//    }
//}
//
//extension GroupGuestThemeGolfView: LTGuestItemViewDelegate {
//    func ltGuestItemView(selectItem aItem: LTGuestItemView) {
//        delegate?.groupGuestThemeView(golfDrive: self)
//    }
//}
