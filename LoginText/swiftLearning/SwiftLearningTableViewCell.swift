//
//  SwiftLearningTableViewCell.swift
//  LoginText
//
//  Created by 譚舒媛 on 2023/3/22.
//

import UIKit

class SwiftLearningTableViewCell: UITableViewCell {
    @IBOutlet weak private var mTextLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setText(viewModel: learningViewModel) {
        mTextLabel.text = viewModel.text
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
