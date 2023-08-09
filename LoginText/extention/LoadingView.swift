//
//  LoadingView.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/23.
//

import UIKit

class LTLoadingView: UIView {
    
    private var mImageView: UIImageView = UIImageView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        let _size: CGFloat = 150.0
        mImageView.frame = CGRect(x: (self.frame.size.width - _size) / 2.0, y: (self.frame.size.height - _size) / 2.0, width: _size, height: _size)
    }
    
    private func setup() {
        var _images: [UIImage] = [UIImage]()
        for _index in 0...112 {
            if let _image: UIImage = UIImage(named: "loading" + String(format: "%03d", _index)) {
                _images.append(_image)
            }
        }
        
        mImageView.contentMode = UIView.ContentMode.scaleAspectFit
        mImageView.animationImages = _images
        mImageView.animationRepeatCount = 0
        mImageView.animationDuration = 5
        mImageView.startAnimating()
        self.addSubview(mImageView)
    }
    
}

extension LTLoadingView {
    
    /// 開啟 Loading
    static func start(to aView: UIView, backgroundColor aBackgroundColor: UIColor = UIColor.black.withAlphaComponent(0.3)) {
        UIApplication.shared.isNetworkActivityIndicatorVisible = true
        DispatchQueue.main.async {
            for _subview in aView.subviews where _subview is LTLoadingView {
                _subview.removeFromSuperview()
            }
        
            let _view: LTLoadingView = LTLoadingView()
            _view.backgroundColor = aBackgroundColor
            _view.frame = CGRect(x: 0.0, y: 0.0, width: aView.frame.size.width, height: aView.frame.size.height)
            _view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            aView.addSubview(_view)
        }
    }
    
    /// 關閉 Loading
    static func stop(from aView: UIView) {
        UIApplication.shared.isNetworkActivityIndicatorVisible = false
        DispatchQueue.main.async {
            for _subview in aView.subviews where _subview is LTLoadingView {
                _subview.removeFromSuperview()
            }
        }
    }
}

