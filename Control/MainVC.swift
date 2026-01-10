//
//  ViewController.swift
//  Push Up App - Prototype
//
//  Created by Veikko Arvonen on 15.12.2025.
//

import UIKit

class MainVC: UIViewController {
    @IBOutlet weak var bottomBlackView: UIView!
    @IBOutlet weak var tokenImageVIew: UIImageView!
    @IBOutlet weak var nineDotsImageView: UIImageView!
    @IBOutlet weak var gearImageView: UIImageView!
    @IBOutlet weak var dailyAvgCounterLabel: UILabel!
    @IBOutlet weak var growthLabel: UILabel!
    @IBOutlet weak var centerView: UIView!
    
    var hasSetUI: Bool = false

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidLayoutSubviews() {
        if !hasSetUI {
            hasSetUI = true
            setUpUI()
        }
    }

    @objc func handleTokenTap() {
        //Open settings area (This will be done later)
        print("Token tapped")
    }
    
    @objc func handleNinedotTap() {
        //Open camera for push ups
        print("Nine dots tapped")
        performSegue(withIdentifier: "startToApps", sender: self)
    }
    
    @objc func handleGearTap() {
        //Start timer and notify user when the amount of compeled push ups is up
        print("Gear tapped")
        performSegue(withIdentifier: "startToSettings", sender: self)
    }

}


//MARK: - Set UI

extension MainVC {
    
    private func setUpUI() {
        let builder = MainVCUI(viewFrame: view.frame, safeArea: view.safeAreaInsets)
        
        bottomBlackView.layer.cornerRadius = 20
        bottomBlackView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        bottomBlackView.layer.masksToBounds = true
        
        //Overview Decoration
        let oDecoration = builder.generateMainDecoration()
        view.addSubview(oDecoration)
        
        //Overview Label
        let oLabel = builder.generateMainHeader()
        view.addSubview(oLabel)
        
        //Tap gestures
        let tokenTap = UITapGestureRecognizer(target: self, action: #selector(handleTokenTap))
        tokenImageVIew.isUserInteractionEnabled = true
        tokenImageVIew.addGestureRecognizer(tokenTap)
        
        let ninedotTap = UITapGestureRecognizer(target: self, action: #selector(handleNinedotTap))
        nineDotsImageView.isUserInteractionEnabled = true
        nineDotsImageView.addGestureRecognizer(ninedotTap)
        
        let gearTap = UITapGestureRecognizer(target: self, action: #selector(handleGearTap))
        gearImageView.isUserInteractionEnabled = true
        gearImageView.addGestureRecognizer(gearTap)
        
        //Middle View lines
        let lines = builder.generateLinesForCenterView(frame: centerView.frame, margin: 5.0)
        for line in lines {
            centerView.addSubview(line)
        }
        
        let columns = builder.generateColumsForCenterView(frame: centerView.frame, margin: 5.0)
        for column in columns {
            centerView.addSubview(column.container)
        }
        
  
/*
        //Bottom black view
        let bView = builder.generateBottomBlackView()
        view.addSubview(bView.container)
        bottomViewComps = bView
        
        let settingsTap = UITapGestureRecognizer(target: self, action: #selector(handleSettingsTap))
        bView.settingsButtonLabel.isUserInteractionEnabled = true
        bView.settingsButtonLabel.addGestureRecognizer(settingsTap)
        
        let cameraTap = UITapGestureRecognizer(target: self, action: #selector(handleCameraTap))
        bView.cameraButtonLabel.isUserInteractionEnabled = true
        bView.cameraButtonLabel.addGestureRecognizer(cameraTap)
        
        let startTap = UITapGestureRecognizer(target: self, action: #selector(handleStartTap))
        bView.startButtonlabel.isUserInteractionEnabled = true
        bView.startButtonlabel.addGestureRecognizer(startTap)
 */
        
    }
    
    
}
