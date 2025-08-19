//
//  OfflineModeSwitcher.swift
//  Bookxpert
//
//  Created by Shiva Kaushik on 19/08/25.
//

import Foundation

class OfflineModeSwitcher {
    
    static let shared = OfflineModeSwitcher()
    
    private init() {}
    
    private let launchInTestModeKey = "launch_in_test_mode"
    
    var isOfflineTestModeEnabled: Bool {
        return UserDefaults.standard.bool(forKey: launchInTestModeKey)
    }
    
    func enableOfflineTestModeOnNextLaunch() {
        UserDefaults.standard.set(true, forKey: launchInTestModeKey)
    }
    
    func disableOfflineTestModeOnNextLaunch() {
        UserDefaults.standard.set(false, forKey: launchInTestModeKey)
    }
    
    func toggleOfflineTestModeOnNextLaunch() {
        let currentValue = isOfflineTestModeEnabled
        UserDefaults.standard.set(!currentValue, forKey: launchInTestModeKey)
    }
}
