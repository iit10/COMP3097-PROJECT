//
//  TaskListView.swift
//  TaskTrack
//
//  Author: Omar Romero
//  Student ID: 101533489
//  Course: COMP3097 - Mobile App Development II
//  Milestone 3: FINAL_PROJECT_APR5 - Core Data @FetchRequest
//  Created: February 4, 2026
//

import SwiftUI
import CoreData

struct TaskListView: View {
    @Environment(\.managedObjectContext) private var viewContext

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \TaskItem.createdAt, ascending: true)],
        animation: .default
    )
    private var tasks: FetchedResults<TaskItem>

    @State private var showingAddTask = false

    var body: some View {
        List {
            if tasks.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.square")
                        .font(.system(size: 52))
                        .foregroundColor(.secondary)
                    Text("No Tasks")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    Text("Tap + to add your first task")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 60)
                .listRowSeparator(.hidden)
            } else {
                ForEach(tasks) { task in
                    TaskRowView(task: task)
                        .onTapGesture {
                            toggleCompletion(task)
                        }
                        .swipeActions(edge: .trailing) {
                            Button("Delete", role: .destructive) {
                                deleteTask(task)
                            }
                        }
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle("My Tasks")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showingAddTask = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2)
                        .foregroundColor(.blue)
                }
            }
        }
        .sheet(isPresented: $showingAddTask) {
            AddTaskView()
        }
    }

    private func toggleCompletion(_ task: TaskItem) {
        task.isCompleted.toggle()
        PersistenceController.shared.save()
    }

    private func deleteTask(_ task: TaskItem) {
        viewContext.delete(task)
        PersistenceController.shared.save()
    }
}

// MARK: - Task Row

struct TaskRowView: View {
    @ObservedObject var task: TaskItem

    private var isOverdue: Bool {
        guard let due = task.dueDate else { return false }
        return due < Date() && !task.isCompleted
    }

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .foregroundColor(task.isCompleted ? .green : .gray)

            VStack(alignment: .leading, spacing: 4) {
                Text(task.title ?? "Untitled")
                    .font(.headline)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(task.isCompleted ? .secondary : .primary)

                HStack {
                    Image(systemName: "calendar")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    if let due = task.dueDate {
                        Text(due, format: .dateTime.month().day().year())
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    if isOverdue {
                        Text("OVERDUE")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.red)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                }
            }

            Spacer()
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(task.isCompleted ? Color.green.opacity(0.1) : Color(.systemGray6))
        )
    }
}

struct TaskListView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            TaskListView()
        }
        .environment(\.managedObjectContext,
                      PersistenceController.preview.container.viewContext)
    }
}
