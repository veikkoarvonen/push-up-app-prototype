//
//  ScreentimeVCUI.swift
//  Push Up App - Prototype
//
//  Created by Veikko Arvonen on 10.1.2026.
//

import UIKit

struct ScreentimeVCUI {
    let viewFrame: CGRect
    let safeArea: UIEdgeInsets
    let sideGap: CGFloat = 35.0
    
    
    //MARK: - Overview label & decoration
    
    func generateMainHeader() -> UILabel {
        let label = UILabel()
        label.text = "Screentime"
        label.font = UIFont(name: C.fonts.bold, size: 40.0)
        label.textColor = .white
        label.textAlignment = .left
        label.frame = CGRect(x: sideGap, y: sideGap + 40.0, width: viewFrame.width - sideGap * 2, height: 60)
        
        if C.testUIwithColors { label.backgroundColor = .red }
        
        return label
    }
    
    func generateMainDecoration() -> UIView {
        let view = UIView()
        view.backgroundColor = UIColor(named: C.Colors.black)
        view.frame = CGRect(x: sideGap, y: sideGap + 50.0 + 30.0, width: viewFrame.width * 0.5, height: 20.0)
        
        return view
    }
}
