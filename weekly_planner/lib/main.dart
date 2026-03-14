import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/weekly_bloc.dart';
import 'bloc/weekly_event.dart';
import 'bloc/weekly_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WeeklyBloc(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: WeeklyPlannerPage(),
      ),
    );
  }
}

class WeeklyPlannerPage extends StatelessWidget {
  const WeeklyPlannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Activity Planner'),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 22, 0, 150),
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(icon: Icon(Icons.person), text: "Trainers"),
              Tab(icon: Icon(Icons.fitness_center), text: "Activities"),
              Tab(icon: Icon(Icons.group), text: "Students"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PlannerList(type: "Trainer"),
            PlannerList(type: "Activity"),
            PlannerList(type: "Student"),
          ],
        ),
        floatingActionButton: Builder(
          builder: (context) {
            return FloatingActionButton.extended(
              backgroundColor: const Color.fromARGB(255, 150, 42, 0),
              onPressed: () => _showAddDialog(context),
              label: const Text(
                "Add New",
                style: TextStyle(color: Colors.white),
              ),
              icon: const Icon(Icons.add, color: Colors.white),
            );
          },
        ),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final controller = TextEditingController();
    final int currentTab = DefaultTabController.of(context).index;

    String label = "Item";
    if (currentTab == 0) label = "Trainer";
    if (currentTab == 1) label = "Activity";
    if (currentTab == 2) label = "Student";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text("Add New $label"),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "Enter name...",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Color.fromARGB(255, 158, 158, 158)),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                final bloc = context.read<WeeklyBloc>();
                if (currentTab == 0) bloc.add(AddTrainer(controller.text));
                if (currentTab == 1) bloc.add(AddActivity(controller.text));
                if (currentTab == 2) bloc.add(AddStudent(controller.text));
                Navigator.pop(context);
              }
            },
            child: const Text("Confirm", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class PlannerList extends StatelessWidget {
  final String type;
  const PlannerList({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeeklyBloc, WeeklyState>(
      builder: (context, state) {
        List<String> items = [];
        IconData icon = Icons.help;
        Color color = Colors.grey;

        if (type == "Trainer") {
          items = state.trainers;
          icon = Icons.person;
          color = Colors.blue;
        } else if (type == "Activity") {
          items = state.activities;
          icon = Icons.fitness_center;
          color = const Color.fromARGB(255, 0, 26, 255);
        } else {
          items = state.students;
          icon = Icons.school;
          color = const Color.fromARGB(255, 172, 76, 175);
        }

        if (items.isEmpty) {
          return Center(child: Text("No $type added yet."));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withOpacity(0.1),
                  child: Icon(icon, color: color),
                ),
                title: Text(
                  items[index],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("$type #${index + 1}"),
                // NEW: Delete button logic
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Color.fromARGB(255, 200, 82, 255),
                  ),
                  onPressed: () {
                    final bloc = context.read<WeeklyBloc>();
                    if (type == "Trainer") bloc.add(DeleteTrainer(index));
                    if (type == "Activity") bloc.add(DeleteActivity(index));
                    if (type == "Student") bloc.add(DeleteStudent(index));
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}
