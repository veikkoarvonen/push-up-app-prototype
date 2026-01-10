//
//  ScreentimeVC.swift
//  Push Up App - Prototype
//
//  Created by Veikko Arvonen on 10.1.2026.
//

import UIKit

class ScreentimeVC: UIViewController {
    
    var hasSetUI = false
    @IBOutlet weak var cameraImageView: UIImageView!
    @IBOutlet weak var sosImageView: UIImageView!
    @IBOutlet weak var remainingMinutesLabel: UILabel!
    @IBOutlet weak var centerView: UIView!
    @IBOutlet weak var bottomStackView: UIStackView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidLayoutSubviews() {
        if !hasSetUI {
            hasSetUI = true
            setUpUI()
        }
    }
    
    @objc func handleCamTap() {
        //Open settings area (This will be done later)
        print("Camera tapped")
    }
    
    
    @objc func handleSosTap() {
        print("Sos tapped")
    }
}


extension ScreentimeVC {
    
    private func setUpUI() {
        
        let builder = ScreentimeVCUI(viewFrame: view.frame, safeArea: view.safeAreaInsets)
        //Overview Decoration
        let oDecoration = builder.generateMainDecoration()
        view.addSubview(oDecoration)
        
        centerView.layer.cornerRadius = 15.0
        bottomStackView.layer.cornerRadius = 15.0
        
        //Overview Label
        let oLabel = builder.generateMainHeader()
        view.addSubview(oLabel)
        
        let camTap = UITapGestureRecognizer(target: self, action: #selector(handleCamTap))
        cameraImageView.isUserInteractionEnabled = true
        cameraImageView.addGestureRecognizer(camTap)
        
        let sosTap = UITapGestureRecognizer(target: self, action: #selector(handleSosTap))
        sosImageView.isUserInteractionEnabled = true
        sosImageView.addGestureRecognizer(sosTap)
    }
    
}
