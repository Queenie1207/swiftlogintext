//
//  URL+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import Foundation

extension URL {
    var queryItemsDictionary: [String: String] {
        var queryItemsDictionary = [String: String]()

        // we replace the "+" to space and then encode space to "%20" otherwise after creating URLComponents object
        // it's not possible to distinguish the real percent from the space in the original URL
        let plusEncodedString = self.absoluteString.replacingOccurrences(of: "+", with: "%20")

        if let queryItems = URLComponents(string: plusEncodedString)?.queryItems {
            queryItems.forEach { queryItemsDictionary[$0.name] = $0.value }
        }
        return queryItemsDictionary
    }
}
