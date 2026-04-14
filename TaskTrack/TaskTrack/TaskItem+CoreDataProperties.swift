//
//  TaskItem+CoreDataProperties.swift
//  TaskTrack
//
//  Author: Omar Romero
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 3: FINAL_PROJECT_APR5 - Core Data entity properties
//  Created: February 4, 2026
//

import Foundation
import CoreData

extension TaskItem {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<TaskItem> {
        return NSFetchRequest<TaskItem>(entityName: "TaskItem")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var title: String?
    @NSManaged public var dueDate: Date?
    @NSManaged public var isCompleted: Bool
    @NSManaged public var createdAt: Date?
}

extension TaskItem: Identifiable {}
