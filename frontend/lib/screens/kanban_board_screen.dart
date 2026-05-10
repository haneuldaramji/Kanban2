import 'package:flutter/material.dart';
import 'package:reorderables/reorderables.dart';

class KanbanBoardScreen extends StatefulWidget {
  final String projectName;
  const KanbanBoardScreen({super.key, required this.projectName});

  @override
  State<KanbanBoardScreen> createState() => _KanbanBoardScreenState();
}

class _KanbanBoardScreenState extends State<KanbanBoardScreen> {
  final Map<String, List<String>> _columns = {
    'To Do': ['Setup Project', 'Design UI'],
    'In Progress': ['Develop Backend'],
    'Done': ['Initial Commit'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.projectName),
        actions: [
          IconButton(icon: const Icon(Icons.person_add), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _columns.keys.map((title) => _buildColumn(title)).toList(),
        ),
      ),
    );
  }

  Widget _buildColumn(String title) {
    List<String> tasks = _columns[title]!;
    
    return Container(
      width: 300,
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const Divider(),
          ReorderableColumn(
            onReorder: (oldIndex, newIndex) {
              setState(() {
                final item = tasks.removeAt(oldIndex);
                tasks.insert(newIndex, item);
              });
            },
            children: tasks.map((task) => Card(
              key: ValueKey(task),
              child: ListTile(title: Text(task)),
            )).toList(),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text('Add Task'),
          ),
        ],
      ),
    );
  }
}
