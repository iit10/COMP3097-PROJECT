# TaskTrack

**Course:** COMP3097 – Mobile App Development II  
**Author:** Omar Romero | Student ID: 101533489  
**Milestone:** Final Project (FINAL_PROJECT_APR5)

---

## Overview

TaskTrack is an iOS task-management MVP built with SwiftUI and Core Data. It lets users create, track, and complete tasks with due dates, with all data persisted locally across app launches.

---

## Features

### Core Functionality
- **Add tasks** – Title + due date via a modal sheet form
- **Complete tasks** – Tap any task row to toggle its completion status
- **Delete tasks** – Swipe left on a task row to reveal a destructive delete action
- **Overdue indicator** – Incomplete tasks past their due date show a red "OVERDUE" badge
- **Empty state** – A friendly placeholder is shown when no tasks exist

### Persistence (Core Data)
- All tasks are stored in a local Core Data SQLite database (`TaskTrack.xcdatamodeld`)
- Tasks survive app termination and device restarts
- The `@FetchRequest` property wrapper keeps the UI automatically in sync with the database
- `PersistenceController` manages the `NSPersistentContainer` stack

### UI / UX
- **Launch screen** – Animated app icon with branding, shown for 2 seconds on startup
- **Navigation stack** – Standard iOS navigation with a `+` toolbar button to add tasks
- **Completion styling** – Completed tasks show a green checkmark, green tinted background, and strikethrough title
- **SwiftUI Previews** – All views have `#Preview` blocks backed by an in-memory Core Data store

---

## Architecture

```
TaskTrackApp.swift              Entry point; injects NSManagedObjectContext via .environment
PersistenceController.swift     Core Data stack (NSPersistentContainer); save helper
TaskTrack.xcdatamodeld          Core Data model — entity: TaskItem
TaskItem+CoreDataClass.swift    NSManagedObject subclass declaration
TaskItem+CoreDataProperties.swift  @NSManaged properties (id, title, dueDate, isCompleted, createdAt)
ContentView.swift               Root view wrapping TaskListView in NavigationStack
TaskListView.swift              @FetchRequest list; toggle/delete actions
AddTaskView.swift               Form sheet; inserts new TaskItem into context
LaunchScreen.swift              Animated splash screen
```

### Core Data Entity: `TaskItem`

| Attribute    | Type    | Notes                        |
|-------------|---------|------------------------------|
| `id`        | UUID    | Unique identifier            |
| `title`     | String  | Task label                   |
| `dueDate`   | Date    | When the task is due         |
| `isCompleted` | Boolean | Completion status (default NO) |
| `createdAt` | Date    | Insert timestamp (sort key)  |

---

## Requirements

- Xcode 14.2+
- iOS 16.0+ deployment target
- No third-party dependencies

## Running the App

1. Open `TaskTrack.xcodeproj` in Xcode
2. Select an iOS Simulator (iPhone 16 or later recommended)
3. Press **⌘R** to build and run
