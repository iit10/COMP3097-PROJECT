//
//  LaunchScreen.swift
//  TaskTrack
//
//  Author: Omar Romero
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 3: FINAL_PROJECT_APR5 - Complete implementation
//  Created: February 4, 2026
//

import SwiftUI

struct LaunchScreen: View {
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.6)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // App icon placeholder
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 120, height: 120)
                        .shadow(radius: 10)
                    
                    Image(systemName: "checkmark.square.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                        .scaleEffect(isAnimating ? 1.0 : 0.6)
                        .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: isAnimating)
                }
                
                VStack(spacing: 10) {
                    Text("TaskTrack")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Stay organized, stay productive")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                    
                    Text("Final Project - Complete Implementation")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                        .fontWeight(.medium)
                }
                
                Spacer()
                
                VStack(spacing: 5) {
                    Text("Omar Romero")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text("Student ID: 101533489")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text("COMP3097 - Mobile App Development II")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text("FINAL_PROJECT_APR5")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.7))
                        .fontWeight(.semibold)
                }
                .padding(.bottom, 50)
            }
            .padding()
        }
        .onAppear {
            isAnimating = true
        }
    }
}

struct LaunchScreen_Previews: PreviewProvider {
    static var previews: some View {
        LaunchScreen()
    }
}
