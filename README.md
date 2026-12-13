# Campus Task Tracker

A simple Flutter app that helps students monitor their assignments and submission status.

## Features

- Assignment dashboard showing total, submitted and pending assignments
- List of assignments with subject, deadline and status
- Submit button with a loading indicator while submitting
- Summary counts that update automatically
- Reset All button that returns every assignment to Pending

## Widgets Used

- `StatelessWidget` and `StatefulWidget`
- `Scaffold`, `AppBar` and `ListView`
- `Card`, `Column` and `Row`
- `TextButton`, `ElevatedButton` and `CircularProgressIndicator`
- Custom widgets: `SummaryCard` and `AssignmentCard`

## How It Works

1. Tap **Submit** on an assignment.
2. The app shows **Submitting...** for 2 seconds (simulated with `Future.delayed`).
3. The status changes to **Submitted** and the dashboard counts update.
4. Tap **Reset All** to start over.

## How to Run

1. Install [Flutter](https://docs.flutter.dev/get-started/install).
2. Create a project: `flutter create campus_task_tracker`
3. Replace `lib/main.dart` with the `main.dart` of this app.
4. Run it:

```bash
cd campus_task_tracker
flutter run
```

## Note

The data is stored in memory only, so it resets when the app restarts.
