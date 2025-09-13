import 'package:flutter/material.dart';
import 'package:gerenciadortarefa/models/tarefa.dart';
import 'package:gerenciadortarefa/services/tarefa_service.dart';

class TarefaScreen extends StatefulWidget {
  final DateTime selectedDay;

  const TarefaScreen({super.key, required this.selectedDay});

  @override
  State<TarefaScreen> createState() => _TarefaScreenState();
}

class _TarefaScreenState extends State<TarefaScreen> {
  void _addTask() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Adicionar tarefa"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() {
                  TarefaService.addTask(widget.selectedDay, Tarefa(titulo: controller.text));
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Salvar"),
          )
        ],
      ),
    );
  }

  void _toggleTask(Tarefa tarefa) {
    setState(() {
      TarefaService.toggleTask(widget.selectedDay, tarefa);
    });
  }

  void _deleteTask(Tarefa tarefa) {
    setState(() {
      TarefaService.removeTask(widget.selectedDay, tarefa);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tasks = TarefaService.getTasks(widget.selectedDay);

    final pending = tasks.where((t) => !t.isDone).toList()..sort((a, b) => a.titulo.compareTo(b.titulo));
    final done = tasks.where((t) => t.isDone).toList()..sort((a, b) => a.titulo.compareTo(b.titulo));
    final allTasks = [...pending, ...done];

    return Scaffold(
      appBar: AppBar(
        title: Text("Dia ${widget.selectedDay.day}/${widget.selectedDay.month}/${widget.selectedDay.year}"),
      ),
      body: ListView.builder(
        itemCount: allTasks.length,
        itemBuilder: (context, index) {
          final tarefa = allTasks[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(
                tarefa.titulo,
                style: TextStyle(
                  decoration: tarefa.isDone ? TextDecoration.lineThrough : null,
                  color: tarefa.isDone ? Colors.grey : Colors.black,
                ),
              ),
              leading: Checkbox(
                value: tarefa.isDone,
                onChanged: (_) => _toggleTask(tarefa),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteTask(tarefa),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple[700],
        onPressed: _addTask,
        child: const Icon(Icons.add, size: 32, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
