
import 'package:gerenciadortarefa/models/tarefa.dart';

class TarefaService {
  // Map com chave = data, valor = lista de tarefas
  static final Map<DateTime, List<Tarefa>> _tasksByDate = {};

  static List<Tarefa> getTasks(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return _tasksByDate[day] ?? [];
  }

  static void addTask(DateTime date, Tarefa tarefa) {
    final day = DateTime(date.year, date.month, date.day);
    if (_tasksByDate[day] == null) {
      _tasksByDate[day] = [];
    }
    _tasksByDate[day]!.add(tarefa);
  }

  static void removeTask(DateTime date, Tarefa tarefa) {
    final day = DateTime(date.year, date.month, date.day);
    _tasksByDate[day]?.remove(tarefa);
  }

  static void toggleTask(DateTime date, Tarefa tarefa) {
    tarefa.isDone = !tarefa.isDone;
  }
}
