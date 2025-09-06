//
//  LoginView.swift
//  LoginSample
//
//  Created by Nguyen Hoang Tuan on 5/9/25.
//

import SwiftUI

struct LoginView: View {
    @ObservedObject var viewModel: LoginViewModel
    @Environment(\.presentationMode) var presentationMode
    
    init(viewModel: LoginViewModel = LoginViewModel()) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        ZStack {
            // Full Screen Background Image
            Image("background")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea(.all)
            
            // Content Overlay
            VStack(spacing: 0) {
                Spacer()
                
                // Main Content Card
                VStack(spacing: 24) {
                    // Login Title
                    HStack {
                        Text("Login")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(Color(red: 0.26, green: 0.52, blue: 0.96))
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    
                    // Input Fields
                    VStack(spacing: 16) {
                        // Email Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Email")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color(red: 0.26, green: 0.52, blue: 0.96))
                            
                            TextField("Enter your email", text: $viewModel.email)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                        }
                        
                        // Password Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Password")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color(red: 0.26, green: 0.52, blue: 0.96))
                            
                            SecureField("Enter your password", text: $viewModel.password)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // Forgot Password Link
                    HStack {
                        Spacer()
                        Button("Forgot Password?") {
                            viewModel.forgotPasswordTapped()
                        }
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(red: 0.26, green: 0.52, blue: 0.96))
                    }
                    .padding(.horizontal, 20)
                    
                    // Social Login Options
                    VStack(spacing: 12) {
                        HStack(spacing: 16) {
                            // Google Login
                            Button(action: {
                                viewModel.socialLoginTapped(type: .google)
                            }) {
                                Image(systemName: "globe")
                                    .font(.system(size: 20))
                                    .foregroundColor(.red)
                                    .frame(width: 50, height: 50)
                                    .background(Color.white)
                                    .cornerRadius(12)
                                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                            }
                            
                            // Facebook Login
                            Button(action: {
                                viewModel.socialLoginTapped(type: .facebook)
                            }) {
                                Image(systemName: "person.2")
                                    .font(.system(size: 20))
                                    .foregroundColor(.white)
                                    .frame(width: 50, height: 50)
                                    .background(Color(red: 0.26, green: 0.52, blue: 0.96))
                                    .cornerRadius(12)
                                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                            }
                            
                            // Apple Login
                            Button(action: {
                                viewModel.socialLoginTapped(type: .apple)
                            }) {
                                Image(systemName: "applelogo")
                                    .font(.system(size: 20))
                                    .foregroundColor(.black)
                                    .frame(width: 50, height: 50)
                                    .background(Color.white)
                                    .cornerRadius(12)
                                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // Error Message
                    if !viewModel.errorMessage.isEmpty {
                        Text(viewModel.errorMessage)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.red)
                            .padding(.horizontal, 20)
                    }
                }
                .padding(.vertical, 40)
                .background(Color.white)
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                .padding(.horizontal, 20)
                
                Spacer()
                
                // Bottom Section with Login Button and Register Link
                HStack {
                    // Register Link
                    Button("New Here? Register") {
                        viewModel.registerTapped()
                    }
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                    
                    Spacer()
                    
                    // Login Button
                    Button(action: {
                        viewModel.login()
                    }) {
                        if viewModel.isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .frame(width: 100, height: 50)
                        } else {
                            Text("Login")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 100, height: 50)
                        }
                    }
                    .background(Color(red: 0.26, green: 0.52, blue: 0.96))
                    .cornerRadius(25)
                    .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
                    .disabled(viewModel.isLoading)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            setupBindings()
        }
    }
    
    private func setupBindings() {
        viewModel.onLoginSuccess = {
            presentationMode.wrappedValue.dismiss()
        }
        
        viewModel.onLoginFailure = { error in
            // Error is already handled by the viewModel's errorMessage
        }
        
        viewModel.onForgotPassword = {
            // Handle forgot password
            print("Forgot password tapped")
        }
        
        viewModel.onRegister = {
            // Handle register
            print("Register tapped")
        }
        
        viewModel.onSocialLogin = { type in
            // Handle social login
            print("Social login tapped: \(type)")
        }
    }
}

// MARK: - Preview
struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
