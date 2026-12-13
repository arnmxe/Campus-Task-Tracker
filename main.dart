import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// Holds the data of one assignment
class Assignment {
  final String title;
  final String subject;
  final String deadline;
  bool isSubmitting = false;
  bool isSubmitted = false;

  Assignment({
    required this.title,
    required this.subject,
    required this.deadline,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Assignment> assignments = [
    Assignment(
      title: "Flutter UI Design",
      subject: "Mobile Application Development",
      deadline: "December 18",
    ),
    Assignment(
      title: "LayoutBuilder Activity",
      subject: "Mobile Application Development",
      deadline: "December 20",
    ),
    Assignment(
      title: "Custom Widgets",
      subject: "Mobile Application Development",
      deadline: "December 22",
    ),
    Assignment(
      title: "Async Programming",
      subject: "Mobile Application Development",
      deadline: "December 24",
    ),
    Assignment(
      title: "State Management",
      subject: "Mobile Application Development",
      deadline: "December 26",
    ),
  ];

  // Goes up on every reset, so old submissions are ignored
  int resetCount = 0;

  Future<void> submitAssignment(Assignment assignment) async {
    final int startedAt = resetCount;

    setState(() {
      assignment.isSubmitting = true;
    });

    // Simulates sending the assignment to a server
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted || startedAt != resetCount) return;

    setState(() {
      assignment.isSubmitting = false;
      assignment.isSubmitted = true;
    });
  }

  void resetAll() {
    setState(() {
      resetCount++;
      for (final assignment in assignments) {
        assignment.isSubmitting = false;
        assignment.isSubmitted = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Summary values are computed every rebuild
    final int total = assignments.length;
    final int submitted = assignments.where((a) => a.isSubmitted).length;
    final int pending = total - submitted;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Campus Task Tracker"),
        backgroundColor: const Color(0xFFE8E5FA),
        actions: [
          TextButton(
            onPressed: resetAll,
            child: const Text("Reset All"),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Assignment Dashboard",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text("Monitor your assignments and submission status."),
          const SizedBox(height: 16),
          SummaryCard(count: total, label: "Total Assignments"),
          SummaryCard(count: submitted, label: "Submitted"),
          SummaryCard(count: pending, label: "Pending"),
          const SizedBox(height: 20),
          const Text(
            "My Assignments",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          for (final assignment in assignments)
            AssignmentCard(
              assignment: assignment,
              onSubmit: () => submitAssignment(assignment),
            ),
        ],
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final int count;
  final String label;

  const SummaryCard({super.key, required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "$count",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class AssignmentCard extends StatelessWidget {
  final Assignment assignment;
  final VoidCallback onSubmit;

  const AssignmentCard({
    super.key,
    required this.assignment,
    required this.onSubmit,
  });

  // Right side of the card: Submit, Submitting... or Completed
  Widget buildAction() {
    if (assignment.isSubmitted) {
      return const Text("Completed");
    }

    if (assignment.isSubmitting) {
      return const Row(
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: 8),
          Text("Submitting..."),
        ],
      );
    }

    return ElevatedButton(
      onPressed: onSubmit,
      child: const Text("Submit"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              assignment.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Subject: ${assignment.subject}"),
            const SizedBox(height: 4),
            Text("Deadline: ${assignment.deadline}"),
            const SizedBox(height: 8),
            SizedBox(
              height: 48,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    assignment.isSubmitted ? "Submitted" : "Pending",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  buildAction(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
