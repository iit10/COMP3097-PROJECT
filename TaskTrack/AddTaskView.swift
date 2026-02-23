//
//  AddTaskView.swift
//  TaskTrack
//
//  Created by Omar Romero on 2026-02-04.
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 2: PROTOTYPE_PROJECT_MAR15 - Added real task saving
//

import SwiftUI

struct AddTaskView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var taskManager: TaskManager
    @State private var title = ""
    @State private var dueDate = Date()
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Task Details") {
                    TextField("Task Title", text: $title)
                    
                    DatePicker("Due Date", selection: $dueDate, displayedComponents: .date)
                }
                
                Section {
                    Button("Save Task") {
                        saveTask()
                    }
                    .disabled(title.isEmpty)
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    /// Save task using TaskManager
    private func saveTask() {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }
        
        taskManager.addTask(title: title.trimmingCharacters(in: .whitespacesAndNewlines), dueDate: dueDate)
        dismiss()
    }
}

#Preview {
    AddTaskView()
        .environmentObject(TaskManager())
}