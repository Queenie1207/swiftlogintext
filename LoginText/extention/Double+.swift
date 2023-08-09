//
//  Double+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import Foundation

extension Double {
    var doubleValue: Double {
//        let double:Decimal =  Decimal.init(floatLiteral: self)
        return NSDecimalNumber(decimal: Decimal(self)).doubleValue
    }
    var intValue: Int {
        return NSDecimalNumber(decimal: Decimal(self)).intValue

    }
}

extension Decimal {
    var doubleValue: Double {
        return NSDecimalNumber(decimal: self).doubleValue
    }

    var intValue: Int {
        return NSDecimalNumber(decimal: self).intValue

    }
}
