//
//  SwiftLearningModel.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/8/7.
//

import Foundation
import SwiftUI

struct learningViewModel {
    var learningType: LearningType = .keyChainWithAPI
    var text: String = ""
}

enum LearningType {
    case keyChainWithAPI
    case keyChainGroup
    case floatingPannel
    case sheetPresentationController
    case showToast
    case TTGSnackBar
    case materialSnackbar
    case swiftUILearning
}

struct SwiftUITestingModel: Identifiable {
    var id: Int
    var name: String
}
