//
//  TaskTrackApp.swift
//  TaskTrack
//
//  Created by Omar Romero on 2026-02-04.
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 2: PROTOTYPE_PROJECT_MAR15 - Added TaskManager for data persistence
//

import SwiftUI

@main
struct TaskTrackApp: App {
    @State private var showLaunchScreen = true
    @StateObject private var taskManager = TaskManager()
    
    var body: some Scene {
        WindowGroup {
            if showLaunchScreen {
                LaunchScreen()
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                showLaunchScreen = false
                            }
                        }
                    }
            } else {
                ContentView()
                    .environmentObject(taskManager)
            }
        }
    }
}