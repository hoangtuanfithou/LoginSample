//
//  Constants.swift
//  LoginSample
//
//  Created by Nguyen Hoang Tuan on 5/9/25.
//

import UIKit
import SwiftUI

struct Constants {
    
    // MARK: - Colors
    struct Colors {
        static let primaryBlue = Color(red: 0.26, green: 0.52, blue: 0.96)
        static let lightBlue = Color(red: 0.54, green: 0.71, blue: 0.97)
        static let white = Color.white
        static let secondary = Color.secondary
        
        // UIKit Colors
        static let primaryBlueUIColor = UIColor(red: 0.26, green: 0.52, blue: 0.96, alpha: 1.0)
        static let lightBlueUIColor = UIColor(red: 0.54, green: 0.71, blue: 0.97, alpha: 1.0)
    }
    
    // MARK: - Fonts
    struct Fonts {
        static let title = Font.system(size: 32, weight: .bold)
        static let subtitle = Font.system(size: 24, weight: .bold)
        static let body = Font.system(size: 16, weight: .medium)
        static let caption = Font.system(size: 14, weight: .medium)
        static let button = Font.system(size: 18, weight: .semibold)
    }
    
    // MARK: - Spacing
    struct Spacing {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let extraLarge: CGFloat = 40
    }
    
    // MARK: - Corner Radius
    struct CornerRadius {
        static let small: CGFloat = 12
        static let medium: CGFloat = 20
        static let large: CGFloat = 25
    }
    
    // MARK: - Shadow
    struct Shadow {
        static let small = Color.black.opacity(0.1)
        static let medium = Color.black.opacity(0.2)
    }
}

