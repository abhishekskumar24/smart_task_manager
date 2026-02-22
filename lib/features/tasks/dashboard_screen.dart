import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'task_api.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final api = TaskApi();
  List tasks = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    tasks = await api.fetchTasks(uid);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, i) =>
            ListTile(title: Text(tasks[i]['title'] ?? '')),
      ),
    );
  }
}