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
        label.font = UIFont(name: C.fonts.bold, size: 50.0)
        label.textColor = .white
        label.textAlignment = .left
        label.frame = CGRect(x: sideGap, y: sideGap + 40.0, width: viewFrame.width - sideGap * 2, height: 60)
        
        if C.testUIwithColors { label.backgroundColor = .red }
        
        return label
    }
    
    func generateOverViewDecoration() -> UIView {
        let view = UIView()
        view.backgroundColor = UIColor(named: C.Colors.black)
        view.frame = CGRect(x: sideGap, y: sideGap + 50.0 + 30.0, width: viewFrame.width * 0.6, height: 20.0)
        
        return view
    }
    
//MARK: - Bottom view
    
    func generateBottomBlackView() -> BottomViewComponents {
        
        //Container
        let viewHeigth = 300.0
        let viewWidth = viewFrame.width - sideGap * 2
        let margin: CGFloat = 15.0
        
        let view = UIView()
        view.backgroundColor = UIColor(named: C.Colors.black)
        view.layer.cornerRadius = 10.0
        view.frame = CGRect(x: sideGap, y: viewFrame.height - sideGap - viewHeigth, width: viewWidth, height: viewHeigth)
        
        //Button section
        
        let heightReservedForButtons: CGFloat = 70.0
        let buttonWidth: CGFloat = (viewWidth - margin * 2) / 3.0
        let buttonY: CGFloat = viewHeigth - margin - heightReservedForButtons
        
        let settingsButtonLabel = UILabel()
        settingsButtonLabel.text = "⛭"
        settingsButtonLabel.textColor = .white
        settingsButtonLabel.textAlignment = .center
        settingsButtonLabel.font = UIFont(name: C.fonts.bold, size: 70.0)
        let settingsX: CGFloat = margin
        settingsButtonLabel.frame = CGRect(x: settingsX, y: buttonY, width: buttonWidth, height: heightReservedForButtons)
        if C.testUIwithColors { settingsButtonLabel.backgroundColor = .green }
        view.addSubview(settingsButtonLabel)
        
        let cameraButtonLabel = UILabel()
        cameraButtonLabel.text = "📷"
        cameraButtonLabel.textColor = .white
        cameraButtonLabel.textAlignment = .center
        cameraButtonLabel.font = UIFont(name: C.fonts.bold, size: 70.0)
        let cameraX: CGFloat = margin + buttonWidth
        cameraButtonLabel.frame = CGRect(x: cameraX, y: buttonY, width: buttonWidth, height: heightReservedForButtons)
        if C.testUIwithColors { cameraButtonLabel.backgroundColor = .orange }
        view.addSubview(cameraButtonLabel)
        
        let startButtonlabel = UILabel()
        startButtonlabel.text = "⏱️"
        startButtonlabel.textColor = .white
        startButtonlabel.textAlignment = .center
        startButtonlabel.font = UIFont(name: C.fonts.bold, size: 70.0)
        let startX: CGFloat = margin + buttonWidth * 2
        startButtonlabel.frame = CGRect(x: startX, y: buttonY, width: buttonWidth, height: heightReservedForButtons)
        if C.testUIwithColors { startButtonlabel.backgroundColor = .green }
        view.addSubview(startButtonlabel)
        
        //Section 1
        
        let remainingSpace: CGFloat = viewHeigth - margin * 2 - heightReservedForButtons
        let counterHeigth: CGFloat = 80.0
        let headerHeigth: CGFloat = 30.0
        let counterY: CGFloat = (remainingSpace - counterHeigth - headerHeigth) / 2.0 + margin
        
        let section1counter = UILabel()
        section1counter.text = "130"
        section1counter.textColor = .white
        section1counter.textAlignment = .center
        section1counter.font = UIFont(name: C.fonts.bold, size: 80.0)
        section1counter.frame = CGRect(x: margin, y: counterY, width: viewWidth - margin * 2, height: counterHeigth)
        if C.testUIwithColors { section1counter.backgroundColor = .red }
        view.addSubview(section1counter)
        
        let section1header = UILabel()
        section1header.text = "Daily average"
        section1header.textColor = .white
        section1header.textAlignment = .center
        section1header.font = UIFont(name: C.fonts.medium, size: 20.0)
        section1header.frame = CGRect(x: margin, y: counterY + counterHeigth, width: viewWidth - margin * 2, height: headerHeigth)
        if C.testUIwithColors { section1header.backgroundColor = .yellow }
        view.addSubview(section1header)
        
        
        return BottomViewComponents(container: view, earnedPointsCounter: section1counter, earnedPointsTitle: section1header, cameraButtonLabel: cameraButtonLabel, startButtonlabel: startButtonlabel, settingsButtonLabel: settingsButtonLabel)
        
    }
    
}

struct BottomViewComponents {
    var container: UIView
    var earnedPointsCounter: UILabel
    var earnedPointsTitle: UILabel
    var cameraButtonLabel: UILabel
    var startButtonlabel: UILabel
    var settingsButtonLabel: UILabel
}
