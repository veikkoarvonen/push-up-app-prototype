//
//  MainVCUI.swift
//  Push Up App - Prototype
//
//  Created by Veikko Arvonen on 15.12.2025.
//

import UIKit

struct MainVCUI {
    
    let viewFrame: CGRect
    let safeArea: UIEdgeInsets
    let sideGap: CGFloat = 35.0
    
    
    //MARK: - Overview label & decoration
    
    func generateMainHeader() -> UILabel {
        let label = UILabel()
        label.text = "Overview"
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
    
    //MARK: - Center view
    
    func generateLinesForCenterView(frame: CGRect, margin: CGFloat) -> [UIView] {
        var views: [UIView] = []
        let containerHeigth = frame.height - 20.0 - margin * 3.0
        for i in 0...5 {
            let line = UIView()
            line.backgroundColor = .gray
            line.alpha = 0.5
            let x = margin
            let heigth = 1.0
            let width = frame.width - margin * 2.0
            let y: CGFloat = margin + containerHeigth * (CGFloat(i) / 5.0)
            line.frame = CGRect(x: x, y: y, width: width, height: heigth)
            views.append(line)
        }
        return views
    }
    
    func generateColumsForCenterView(frame: CGRect, margin: CGFloat) -> [CenterColumn] {
        var columns: [CenterColumn] = []
        let containerHeigth = frame.height - 20.0 - margin * 2.0
        for i in 0..<7 {
            let column = UIView()
            column.backgroundColor = .gray
            column.layer.cornerRadius = 5.0
            
            let x = margin + frame.width / 7.0 * CGFloat(i)
            let y = 30.0
            let width = frame.width / 7.0 - margin
            let heigth = containerHeigth - 30.0
            column.frame = CGRect(x: x, y: y, width: width, height: heigth)
            
            let label = UILabel()
            label.text = "22"
            label.textAlignment = .center
            label.textColor = .white
            label.font = UIFont(name: C.fonts.bold, size: 12.0)
            column.addSubview(label)
            label.frame = CGRect(x: 0, y: 0, width: column.frame.width, height: 15.0)
            
            columns.append(CenterColumn(container: column, label: label))
        }
        return columns
    }
    
}


struct CenterColumn {
    var container: UIView
    var label: UILabel
}
