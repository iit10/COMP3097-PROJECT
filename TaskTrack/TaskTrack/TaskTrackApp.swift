//
//  TaskTrackApp.swift
//  TaskTrack
//
//  Author: Omar Romero
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 3: FINAL_PROJECT_APR5 - Core Data integration
//  Created: February 4, 2026
//

import SwiftUI

@main
struct TaskTrackApp: App {
    @State private var showLaunchScreen = true
    let persistence = PersistenceController.shared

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
                    .environment(\.managedObjectContext, persistence.container.viewContext)
            }
        }
    }
}
