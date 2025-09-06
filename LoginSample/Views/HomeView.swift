//
//  HomeView.swift
//  LoginSample
//
//  Created by Nguyen Hoang Tuan on 5/9/25.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel
    
    var body: some View {
        ZStack {
            // Full Screen Background Image
            Image("background")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea(.all)
            
            // Content Overlay
            VStack(spacing: 0) {
                // Title
                Text(viewModel.title)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.secondary)
                    .padding(.top, 60)
                
                Spacer()
                
                // Middle white section with content
                VStack(spacing: 20) {
                    // Logo in Light Blue Circle (matching Figma)
                    ZStack {
                        Circle()
                            .fill(Color(red: 0.54, green: 0.71, blue: 0.97))
                            .frame(width: 60, height: 60)
                        
                        Image("logomark")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 30, height: 30)
                            .foregroundColor(.white)
                    }
                    
                    // Text Content
                    VStack(spacing: 8) {
                        Text(viewModel.mainTitle)
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(Color(red: 0.26, green: 0.52, blue: 0.96))
                        
                        Text(viewModel.subtitle)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Color(red: 0.54, green: 0.71, blue: 0.97))
                        
                        Text(viewModel.description)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Color(red: 0.54, green: 0.71, blue: 0.97))
                    }
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                }
                
                Spacer()
                
                // Bottom section with right-aligned button
                HStack {
                    Spacer()
                    
                    // Get Started Button - Right aligned
                    Button(action: {
                        viewModel.getStartedButtonTapped()
                    }) {
                        Text(viewModel.buttonTitle)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 150, height: 50)
                            .background(Color.clear)
                            .overlay(
                                RoundedRectangle(cornerRadius: 25)
                                    .stroke(Color.white, lineWidth: 2)
                            )
                    }
                    .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
                    .padding(.trailing, 20)
                    .padding(.bottom, 40)
                }
            }
        }
    }
}

// MARK: - Preview
struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView(viewModel: HomeViewModel())
    }
}
