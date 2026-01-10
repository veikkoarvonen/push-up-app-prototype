//
//  SettingsVC.swift
//  Push Up App - Prototype
//
//  Created by Veikko Arvonen on 10.1.2026.
//

import UIKit

class SettingsVC: UIViewController {
    
    var hasSetUI: Bool = false
    @IBOutlet weak var blockAppsButton: UIButton!
    @IBOutlet weak var pushUpCountLabel: UILabel!
    @IBOutlet weak var psuhUpCountSlider: UISlider!
    @IBOutlet weak var minuteCountLabel: UILabel!
    @IBOutlet weak var minuteCountSlider: UISlider!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidLayoutSubviews() {
        if !hasSetUI {
            hasSetUI = true
            setUpUI()
        }
    }
    
    @IBAction func blockAppsPressed(_ sender: UIButton) {
        
    }
    
    @IBAction func pushUpSliderChange(_ sender: UISlider) {
        pushUpCountLabel.text = "\(sender.value.rounded())"
    }
    
    @IBAction func minuteSliderChange(_ sender: UISlider) {
        minuteCountLabel.text = "\(sender.value.rounded())"
    }
    
    
}

extension SettingsVC {
    
    private func setUpUI() {
        let builder = SettingsVCUI(viewFrame: view.frame, safeArea: view.safeAreaInsets)
        //Overview Decoration
        let oDecoration = builder.generateMainDecoration()
        view.addSubview(oDecoration)
        
        //Overview Label
        let oLabel = builder.generateMainHeader()
        view.addSubview(oLabel)
    }
    
}
