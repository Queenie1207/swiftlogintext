//
//  UICollectionView+.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit

extension UICollectionView {

    func registerCell(_ aCell: UICollectionViewCell.Type) {
        self.register(UINib(nibName: "\(aCell.self)", bundle: nil), forCellWithReuseIdentifier: "\(aCell.self)")
    }

    func registerCells(_ aCells: [UICollectionViewCell.Type]) {
        for _cell in aCells {
            self.register(UINib(nibName: "\(_cell.self)", bundle: nil), forCellWithReuseIdentifier: "\(_cell.self)")
        }
    }

    func dequeueReusableCell<T: UICollectionViewCell>(for aIndexPath: IndexPath) -> T {
        return self.dequeueReusableCell(withReuseIdentifier: "\(T.self)", for: aIndexPath) as! T
    }

    func registerSupplementaryViewWithHeader(_ aView: UICollectionReusableView.Type) {
        self.register(UINib(nibName: "\(aView.self)", bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "\(aView.self)")
    }

    func dequeueReusableSupplementaryViewWithHeader<T: UICollectionReusableView>(for aIndexPath: IndexPath) -> T {
        return self.dequeueReusableSupplementaryView(ofKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "\(T.self)", for: aIndexPath) as! T
    }

}
