//
//  HomeViewModel.swift
//  LoginSample
//
//  Created by Nguyen Hoang Tuan on 5/9/25.
//

import Foundation
import UIKit
import SwiftUI

class HomeViewModel: ObservableObject {
    
    // MARK: - Properties
    private(set) var title: String = "Home Page"
    private(set) var mainTitle: String = "Lorem"
    private(set) var subtitle: String = "consequat duis"
    private(set) var description: String = "enim velit"
    private(set) var buttonTitle: String = "Get Started"
    
    // MARK: - Colors
    private(set) var primaryBlue: UIColor = UIColor(red: 0.26, green: 0.52, blue: 0.96, alpha: 1.0) // #4285F4
    private(set) var lightBlue: UIColor = UIColor(red: 0.54, green: 0.71, blue: 0.97, alpha: 1.0) // #8AB4F8
    private(set) var white: UIColor = .white
    private(set) var lightGray: UIColor = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
    
    // MARK: - Actions
    var onGetStartedTapped: (() -> Void)?
    var onNavigateToLogin: (() -> Void)?
    
    // MARK: - Methods
    func getStartedButtonTapped() {
        onNavigateToLogin?()
    }
}
