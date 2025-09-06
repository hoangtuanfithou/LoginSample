//
//  LoginViewModel.swift
//  LoginSample
//
//  Created by Nguyen Hoang Tuan on 5/9/25.
//

import Foundation
import UIKit
import SwiftUI

class LoginViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""
    
    // MARK: - Colors
    private(set) var primaryBlue: UIColor = UIColor(red: 0.26, green: 0.52, blue: 0.96, alpha: 1.0) // #4285F4
    private(set) var lightBlue: UIColor = UIColor(red: 0.54, green: 0.71, blue: 0.97, alpha: 1.0) // #8AB4F8
    private(set) var white: UIColor = .white
    
    // MARK: - Actions
    var onLoginSuccess: (() -> Void)?
    var onLoginFailure: ((String) -> Void)?
    var onForgotPassword: (() -> Void)?
    var onRegister: (() -> Void)?
    var onSocialLogin: ((SocialLoginType) -> Void)?
    
    // MARK: - Methods
    func login() {
        guard validateInputs() else { return }
        
        isLoading = true
        errorMessage = ""
        
        // Simulate login API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.isLoading = false
            
            if self.email == "test@example.com" && self.password == "password" {
                self.onLoginSuccess?()
            } else {
                self.errorMessage = "Invalid email or password"
                self.onLoginFailure?(self.errorMessage)
            }
        }
    }
    
    func forgotPasswordTapped() {
        onForgotPassword?()
    }
    
    func registerTapped() {
        onRegister?()
    }
    
    func socialLoginTapped(type: SocialLoginType) {
        onSocialLogin?(type)
    }
    
    private func validateInputs() -> Bool {
        if email.isEmpty {
            errorMessage = "Email is required"
            return false
        }
        
        if !isValidEmail(email) {
            errorMessage = "Please enter a valid email"
            return false
        }
        
        if password.isEmpty {
            errorMessage = "Password is required"
            return false
        }
        
        if password.count < 6 {
            errorMessage = "Password must be at least 6 characters"
            return false
        }
        
        return true
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
}

// MARK: - Social Login Types
enum SocialLoginType {
    case google
    case facebook
    case apple
}

