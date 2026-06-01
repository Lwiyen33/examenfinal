import 'package:flutter/material.dart';
import 'task.dart';
import 'task_service.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final TaskService _taskService = TaskService();
  final TextEditingController _controller = TextEditingController();

  // 1. Méthode _addTask() — ajoute une tâche via TaskService si le champ n'est pas vide
  Future<void> _addTask() async {
    if (_controller.text.trim().isEmpty) return;

    await _taskService.addTask(_controller.text.trim());
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes tâches'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Champ d'ajout de tâche
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Nouvelle tâche',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // 2. StreamBuilder pour afficher la liste des tâches
          Expanded(
            child: StreamBuilder<List<Task>>(
              stream: _taskService.getTasks(), // stream temps réel
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }
                if (snapshot.data == null || snapshot.data!.isEmpty) {
                  return const Text('Aucune tâche');
                }

                final tasks = snapshot.data!;
                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return ListTile(
                      title: Text(task.title),
                      // Afficher une icône cochée ou non selon task.done
                      leading: Icon(
                        task.done
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: task.done ? Colors.green : Colors.grey,
                      ),
                      onTap: () => _taskService.toggleTask(task), 
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
