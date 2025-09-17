//
//  CurrencyTextField.swift
//  Dandy
//
//  Created by Obaro Moses on 16/09/2025.
//

import UIKit

@IBDesignable
class CurrencyTextField: UITextField {
    
    var country: Country? {
           didSet {
               updateLeftView()
           }
       }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        // Basic style
        borderStyle = .roundedRect
        font = UIFont.systemFont(ofSize: 16, weight: .medium)
        textAlignment = .left
        
        // Right View (chevron)
        let chevron = UIImageView(image: UIImage(named: "chevron_down"))
        chevron.contentMode = .scaleAspectFit
        chevron.frame = CGRect(x: 12, y: 0, width: 20, height: 20)
        let rightContainer = UIView(frame: CGRect(x: 0, y: 0, width: 20 + 24, height: 24))
        rightContainer.addSubview(chevron)
        
        rightView = rightContainer
        rightViewMode = .always
    }
    
    private func updateLeftView() {
        guard let image = country?.flagImage else { return }
        
        let flagImageView = UIImageView(image: image)
        flagImageView.contentMode = .scaleAspectFill
        flagImageView.frame = CGRect(x: 12, y: 0, width: 24, height: 24)
        flagImageView.layer.cornerRadius = 12
        flagImageView.clipsToBounds = true
        
        let leftContainer = UIView(frame: CGRect(x: 0, y: 0, width: 24 + 24, height: 24))
        leftContainer.addSubview(flagImageView)
        
        leftView = leftContainer
        leftViewMode = .always
        
    }

}
