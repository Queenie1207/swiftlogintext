////
////  TourGuestThemeGolfView.swift
////  com.liontravel.ios.consumer.dev
////
////  Created by 譚舒媛 on 2023/5/24.
////  Copyright © 2023 Taiwan Seibu Information Technology. All rights reserved.
////
//
//import UIKit
//protocol TourGuestThemeGolfViewDelegate: AnyObject {
//    func tourGuestThemeGolfView(didClick view: TourGuestThemeGolfView, type: TextFieldType)
//}
//
//class TourGuestThemeGolfView: BaseXibView {
//    @IBOutlet weak private var mLTTitleGradientView: LTTitleGradientContentView!
//    @IBOutlet weak private var mStartTimeTextFeild: LTFloatTitleTextField!
//    @IBOutlet weak private var mStartTimeButton: UIButton!
//    @IBOutlet weak private var mBallToolCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mBallToolButton: UIButton!
//    @IBOutlet weak private var mCartsCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mCartsButton: UIButton!
//    @IBOutlet weak private var mCaddieCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mCaddieButton: UIButton!
//    @IBOutlet weak private var mGuideCheckBoxBtn: UIButton!
//    @IBOutlet weak private var mGuideButton: UIButton!
//    private var mViewModel: TourGuestViewModel!
//    weak var delegate: TourGuestThemeGolfViewDelegate?
//    
//    var themeTitle: String = "高爾夫資料" {
//        didSet {
//            mLTTitleGradientView.title = themeTitle
//            mLTTitleGradientView.hiddenSubTitle = true
//        }
//    }
//    
//    func setData(guestModel: TourGuestViewModel) {
//        mViewModel = guestModel
//        if let _driveTime: Int = guestModel.tempGolfData.driveTime {
//            switch _driveTime {
//            case 1:
//                mStartTimeTextFeild.text = "開球時段 - 06:00 ~ 08:00"
//            case 2:
//                mStartTimeTextFeild.text = "開球時段 - 08:00 ~ 10:00"
//            case 3:
//                mStartTimeTextFeild.text = "開球時段 - 10:00 ~ 12:00"
//            case 4:
//                mStartTimeTextFeild.text = "開球時段 - 12:00 ~ 14:00"
//            default:
//                mStartTimeTextFeild.text = nil
//            }
//        } else {
//            mStartTimeTextFeild.text = nil
//        }
//        mBallToolCheckBoxBtn.isSelected = guestModel.tempGolfData.isBallTool ?? false
//        mCartsCheckBoxBtn.isSelected = guestModel.tempGolfData.isCarts ?? false
//        mCaddieCheckBoxBtn.isSelected = guestModel.tempGolfData.isCaddie ?? false
//        mGuideCheckBoxBtn.isSelected = guestModel.tempGolfData.isGuide ?? false
//    }
//    
//    func validate() -> Bool /* String? */ {
//        guard let _startTime: String = mStartTimeTextFeild.text, !_startTime.isEmpty else {
//            mStartTimeTextFeild.error = "此欄位必填"
//            return false
//        }
//        mViewModel.tempGolfData.isBallTool = mBallToolCheckBoxBtn.isSelected
//        mViewModel.tempGolfData.isCarts = mCartsCheckBoxBtn.isSelected
//        mViewModel.tempGolfData.isCaddie = mCaddieCheckBoxBtn.isSelected
//        mViewModel.tempGolfData.isGuide = mGuideCheckBoxBtn.isSelected
//        return true
//    }
//    
//    @IBAction func onClickButtonHandler(_ sender: UIButton) {
//        switch sender {
//        case mStartTimeButton:
//            delegate?.tourGuestThemeGolfView(didClick: self, type: .golfStartTime)
//        case mBallToolButton:
//            mBallToolCheckBoxBtn.isSelected.toggle()
//        case mCartsButton:
//            mCartsCheckBoxBtn.isSelected.toggle()
//        case mCaddieButton:
//            mCaddieCheckBoxBtn.isSelected.toggle()
//        case mGuideButton:
//            mGuideCheckBoxBtn.isSelected.toggle()
//        default:
//            break
//        }
//    }
//}
