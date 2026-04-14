//
//  PersistenceController.swift
//  TaskTrack
//
//  Author: Omar Romero
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 3: FINAL_PROJECT_APR5 - Core Data stack
//  Created: February 4, 2026
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    // In-memory store for SwiftUI previews
    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let ctx = result.container.viewContext
        let samples: [(String, Int, Bool)] = [
            ("Complete iOS Assignment", 3, false),
            ("Study for Midterm Exam", 5, false),
            ("Submit Project Proposal", -1, true),
            ("Team Meeting", 2, false),
            ("Code Review Session", 7, false)
        ]
        for (title, dayOffset, completed) in samples {
            let task = TaskItem(context: ctx)
            task.id = UUID()
            task.title = title
            task.dueDate = Calendar.current.date(byAdding: .day, value: dayOffset, to: Date())
            task.isCompleted = completed
            task.createdAt = Date()
        }
        try? ctx.save()
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "TaskTrack")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Core Data store failed to load: \(error), \(error.userInfo)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
    }

    // Saves the view context if there are pending changes
    func save() {
        let context = container.viewContext
        guard context.hasChanges else { return }
        do {
            try context.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved Core Data save error: \(nsError), \(nsError.userInfo)")
        }
    }
}
