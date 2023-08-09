//
//  UITableView+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import Foundation
import UIKit

extension UITableView {

    func registerCell(_ aCell: UITableViewCell.Type) {
        self.register(UINib(nibName: "\(aCell.self)", bundle: nil), forCellReuseIdentifier: "\(aCell.self)")
    }

    func registerCells(_ aCells: [UITableViewCell.Type]) {
        for _cell in aCells {
            self.register(UINib(nibName: "\(_cell.self)", bundle: nil), forCellReuseIdentifier: "\(_cell.self)")
        }
    }

    func dequeueReusableCell<T: UITableViewCell>() -> T? {
        return self.dequeueReusableCell(withIdentifier: "\(T.self)") as? T
    }

    func dequeueReusableCell<T: UITableViewCell>(for aIndexPath: IndexPath) -> T {
        return self.dequeueReusableCell(withIdentifier: "\(T.self)", for: aIndexPath) as! T
    }

    func registerHeaderFooterView(_ aView: UITableViewHeaderFooterView.Type) {
        self.register(UINib(nibName: "\(aView.self)", bundle: nil), forHeaderFooterViewReuseIdentifier: "\(aView.self)")
    }

    func registerHeaderFooterViews(_ aViews: [UITableViewHeaderFooterView.Type]) {
        for _view in aViews {
            self.register(UINib(nibName: "\(_view.self)", bundle: nil), forHeaderFooterViewReuseIdentifier: "\(_view.self)")
        }
    }

    func dequeueReusableHeaderFooterView<T: UITableViewHeaderFooterView>() -> T {
        return self.dequeueReusableHeaderFooterView(withIdentifier: "\(T.self)") as! T
    }

}
