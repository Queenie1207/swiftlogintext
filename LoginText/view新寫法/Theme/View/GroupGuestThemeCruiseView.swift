////
////  GroupGuestThemeCruiseView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by roja on 2019/5/11.
////  Copyright © 2019 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//
//class GroupGuestThemeCruiseView: GroupGuestThemeView {
//    class func create() -> GroupGuestThemeCruiseView {
//        let _view: GroupGuestThemeCruiseView = UINib(nibName: "GroupGuestThemeCruiseView", bundle: nil).instantiate(withOwner: nil, options: nil)[0] as! GroupGuestThemeCruiseView
//        return _view
//    }
//    
//    @IBOutlet weak private var mWheelchairItemView: LTGuestItemView!
//    
//    override func setData(guestModel: TourGuestViewModel) {
//        super.setData(guestModel: guestModel)
//        
//        if let _wheelchair: Int = guestModel.tempCruiseData.wheelchair {
//            switch _wheelchair {
//            case 0:
//                mWheelchairItemView.title = GroupGuestThemeViewText.wheelchair.text + " - " + BasicText.noNeed.text
//            case 1:
//                mWheelchairItemView.title = GroupGuestThemeViewText.wheelchair.text + " - " + BasicText.bringBySelf.text
//            case 2:
//                mWheelchairItemView.title = GroupGuestThemeViewText.wheelchair.text + " - " + BasicText.borrowWhenOnOffBoat.text
//            default:
//                mWheelchairItemView.title = nil
//            }
//        } else {
//            mWheelchairItemView.title = nil
//        }
//    }
//    
//    override func addTarget() {
//        super.addTarget()
//        mWheelchairItemView.delegate = self
//    }
//}
//
//extension GroupGuestThemeCruiseView: LTGuestItemViewDelegate {
//    func ltGuestItemView(selectItem aItem: LTGuestItemView) {
//        delegate?.groupGuestThemeView(cruiseWheelchair: self)
//    }
//}
