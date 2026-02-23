//
//  Task.swift
//  TaskTrack
//
//  Created by Omar Romero on 2026-02-04.
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 2: PROTOTYPE_PROJECT_MAR15 - Added persistence
//

import Foundation

// MARK: - Simple Task Model
struct Task: Identifiable, Codable {
    let id = UUID()
    var title: String
    var dueDate: Date
    var isCompleted: Bool
    
    init(title: String, dueDate: Date, isCompleted: Bool = false) {
        self.title = title
        self.dueDate = dueDate
        self.isCompleted = isCompleted
    }
}

// MARK: - Simple Task Manager
class TaskManager: ObservableObject {
    @Published var tasks: [Task] = []
    
    private let tasksFileName = "tasks.json"
    
    init() {
        loadTasks()
    }
    
    /// Load tasks from JSON file
    func loadTasks() {
        guard let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return
        }
        
        let fileURL = documentsPath.appendingPathComponent(tasksFileName)
        
        do {
            let data = try Data(contentsOf: fileURL)
            tasks = try JSONDecoder().decode([Task].self, from: data)
        } catch {
            // If file doesn't exist or can't be read, load sample data
            tasks = Task.sampleTasks
            saveTasks()
        }
    }
    
    /// Save tasks to JSON file
    func saveTasks() {
        guard let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return
        }
        
        let fileURL = documentsPath.appendingPathComponent(tasksFileName)
        
        do {
            let data = try JSONEncoder().encode(tasks)
            try data.write(to: fileURL)
        } catch {
            print("Error saving tasks: \(error)")
        }
    }
    
    /// Add a new task
    func addTask(title: String, dueDate: Date) {
        let newTask = Task(title: title, dueDate: dueDate)
        tasks.append(newTask)
        saveTasks()
    }
    
    /// Toggle task completion
    func toggleTaskCompletion(taskId: UUID) {
        if let index = tasks.firstIndex(where: { $0.id == taskId }) {
            tasks[index].isCompleted.toggle()
            saveTasks()
        }
    }
}

// MARK: - Sample Data
extension Task {
    static let sampleTasks: [Task] = [
        Task(title: "Complete iOS Assignment", dueDate: Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date()),
        Task(title: "Study for Midterm Exam", dueDate: Calendar.current.date(byAdding: .day, value: 5, to: Date()) ?? Date()),
        Task(title: "Submit Project Proposal", dueDate: Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date(), isCompleted: true),
        Task(title: "Team Meeting", dueDate: Calendar.current.date(byAdding: .day, value: 2, to: Date()) ?? Date()),
        Task(title: "Code Review Session", dueDate: Calendar.current.date(byAdding: .day, value: 7, to: Date()) ?? Date())
    ]
}