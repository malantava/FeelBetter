//
//  AppConstants.swift
//  FeelBetter
//
//  Created by Air on 11.12.24.
//

import Foundation
import UIKit
import SwiftUI

struct Constants {
    
    static let currentCalendar = Calendar.current
    
}

extension Date {
    var dayStart: Date {
        return Constants.currentCalendar.startOfDay(for: self)
    }
}

extension Color {
    var components: (red: Double, green: Double, blue: Double) {
        var red:   CGFloat = 0
        var green: CGFloat = 0
        var blue:  CGFloat = 0
        
        guard UIColor(self).getRed(&red, green: &green, blue: &blue, alpha: nil) else { return (0, 0, 0)}
        
        return (Double(red), Double(green), Double(blue))
    }
}
