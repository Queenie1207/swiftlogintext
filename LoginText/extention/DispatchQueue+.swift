//
//  DispatchQueue+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import Foundation

enum Log {
    /// 印出當前執行緒的資訊, action => 當前位置 ex. queue(action: "呼叫我的訂單列表")
    static func queue(action aAction: String) {
        DispatchQueue.log(action: aAction)
    }
}

extension DispatchQueue {
    static func log(action aAction: String) {
        print("""
                \(aAction):
                ⚙️\(String(validatingUTF8: __dispatch_queue_get_label(nil))!)
                ⛓\(Thread.current)
            """)
    }
}
