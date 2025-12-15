//
//  ViewController.swift
//  Push Up App - Prototype
//
//  Created by Veikko Arvonen on 15.12.2025.
//

import UIKit

class MainVC: UIViewController {
    
    var hasSetUI: Bool = false
    var bottomViewComps: BottomViewComponents!
    let camera = CameraManager()

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidLayoutSubviews() {
        if !hasSetUI {
            hasSetUI = true
            setUpUI()
        }
    }
    
    @objc func handleSettingsTap() {
        //Open settings area (This will be done later)
        print("Settings tapped")
    }
    
    @objc func handleCameraTap() {
        //Open camera for push ups
        
    }
    
    @objc func handleStartTap() {
        //Start timer and notify user when the amount of compeled push ups is up
        print("Start tapped")
    }

}


//MARK: - Set UI

extension MainVC {
    
    private func setUpUI() {
        view.backgroundColor = UIColor(named: C.Colors.main)
        let builder = MainVCUI(viewFrame: view.frame, safeArea: view.safeAreaInsets)
        
        //Overview Decoration
        let oDecoration = builder.generateOverViewDecoration()
        view.addSubview(oDecoration)
        
        //Overview Label
        let oLabel = builder.generateMainHeader()
        view.addSubview(oLabel)
        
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
        
    }
    
    
}
