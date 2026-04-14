//
//  AddTaskView.swift
//  TaskTrack
//
//  Author: Omar Romero
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 3: FINAL_PROJECT_APR5 - Core Data insert
//  Created: February 4, 2026
//

import SwiftUI
import CoreData

struct AddTaskView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.managedObjectContext) private var viewContext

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
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }

    private func saveTask() {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let newTask = TaskItem(context: viewContext)
        newTask.id = UUID()
        newTask.title = trimmed
        newTask.dueDate = dueDate
        newTask.isCompleted = false
        newTask.createdAt = Date()

        PersistenceController.shared.save()
        dismiss()
    }
}

struct AddTaskView_Previews: PreviewProvider {
    static var previews: some View {
        AddTaskView()
            .environment(\.managedObjectContext,
                          PersistenceController.preview.container.viewContext)
    }
}
