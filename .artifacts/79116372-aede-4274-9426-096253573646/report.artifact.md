# Lab 5: SimpleTask App in Flutter - Implementation Report

**Course:** SOFE4640U - Mobile Application Development
**Term:** Fall 2026
**Student Name / ID:** [Your Name / Student ID]

---

## Overview & Architecture

For Lab 5, the "SimpleTask" application previously built in Kotlin (Labs 2–4) was re-implemented using Flutter and Dart. The app manages tasks in-memory during the application session (cleared when the app is closed, requiring no persistent database), featuring a Home screen to list tasks or display an empty state asset, a New Task screen with form inputs, date picker, color selection, validation, and navigation, as well as an interactive delete confirmation dialog.

---

## Implementation Details

### 1. Home Screen & State Management
- **State (`_HomeScreenState`):** Maintains a local `List<Task>` holding task objects (`title`, `description`, `deadline`, and `color`).
- **Empty State:** When `_tasks.isEmpty`, a centered layout displays an asset image (`assets/no_tasks.png`) alongside the required message: *"No tasks here."* styled with custom theme colors.
- **Task Listing:** When tasks exist, they are displayed using a `ListView.builder` with customized `Card` widgets. Each card highlights the task's assigned color via a vertical accent bar and background tint, displaying the title, truncated description, and formatted deadline (`YYYY-MM-DD`).
- **Delete Functionality:** Long-pressing any task card triggers an `AlertDialog` asking the user to confirm deletion (`Cancel` or `Delete`). Confirming removes the task from state and shows a confirmation `SnackBar`.

### 2. New Task Screen & Navigation
- **Navigation:** Tapping the Floating Action Button (`+`) on the Home screen invokes `Navigator.push` to open the `NewTaskScreen`. Returning a newly created `Task` object adds it to the Home screen list. The back arrow in the `AppBar` uses `Navigator.pop(context)` to return without adding a task.
- **Form & Inputs:** Contains a title input, a multi-line description input, a date picker (`showDatePicker`) for the deadline, and a color picker supporting at least five distinct colors (teal, amber, indigo, deep orange, purple) with selection indicator checkmarks.
- **Scrolling & Keyboard Handling:** Wrapped in a `SingleChildScrollView` to prevent layout overflow and ensure no field is cut off when the software keyboard is active.
- **Validation:** Tapping the "Done" button verifies that the title is not empty. If empty, a prominent red error banner is displayed and the app stays on the screen with nothing added; otherwise, it passes the new task back to the Home screen.

### 3. Custom Styling & Theme
- **Theme Colors:** Built using Material 3 (`useMaterial3: true`) with a custom `ColorScheme` seeded from `Colors.teal`, featuring deep teal primary bars, amber floating action buttons, and custom button shapes.
- **Additional Styling:** Includes gradient backgrounds on the Home screen, rounded card containers with colored borders, custom padding, and clear icon indicators.

---

## Problems Hit & Solutions

1. **Keyboard Overflow:** Initially, fixed-height columns on smaller viewports can cause pixel-overflow errors when the on-screen keyboard appears. This was resolved by wrapping the `NewTaskScreen` body in a `SingleChildScrollView`.
2. **Date Formatting:** Standardized date representation across platforms using `DateTime` formatting to display clean `YYYY-MM-DD` strings on task cards and deadline pickers.
3. **Color Selection State:** Implemented a reactive row of circular `GestureDetector` widgets with visual checkmarks and shadows to allow intuitive color selection for each task.

---

## Required Screenshots Checklist
- [ ] **Home screen with "No tasks here." and asset image**
- [ ] **New Task screen showing the empty-title error message**
- [ ] **Home screen with at least three tasks in different colors**
- [ ] **Delete confirmation AlertDialog**
