import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/* WIDGETS COMPARTIDOS */

  void main() async{
    runApp(const MainGlobalApp());
  }


/* NAVEGACIÓN */
 class MainNavigatelApp extends StatelessWidget {
    const MainNavigatelApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: "Navegación",
        home: TaskPage(),
      );
    }
  }


/* ESTADOS LOCALES */
 class MainLocalWidget extends StatelessWidget {
    const MainLocalWidget({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text("Estados Locales")),
        body: Center(
          child: Column (
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CounterWidget()
            ]
            )
        ),
      );
    }
  }

  // --------------------------------------------------------------
  //             Incrementar y Decrementar un Contador
  // --------------------------------------------------------------
  class CounterWidget extends StatelessWidget {
    int counter = 0;

    @override
    Widget build(BuildContext context) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Contador: $counter"),
            ElevatedButton(
              onPressed: () {
                counter++;
                print("Contador incrementado: $counter");
              }, 
              child: Text("Incrementar")
            ),
            ElevatedButton(
              onPressed: () {
                counter--;
                print("Contador decrementado: $counter");
              }, 
              child: Text("Decrementar")
            )
          ],
        ),
      );
    }
  }
  
  // --------------------------------------------------------------
  //     Incrementar y Decrementar un Contador con Estado Local
  // --------------------------------------------------------------
  class CounterfulWidget extends StatefulWidget {
    const CounterfulWidget({super.key});

    @override
    State<CounterfulWidget> createState() => _CounterfulWidgetState();
  }

  class _CounterfulWidgetState extends State<CounterfulWidget> {
    int counter = 0;

    @override
    initState() {
      super.initState();
      setState(() {
          counter = 0;
      });
    }

    @override
    Widget build(BuildContext context) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Contador: $counter"),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                  if (counter >= 10) {
                    counter = 10;
                  }
                });
                print("Contador incrementado: $counter");
              }, 
              child: Text("Incrementar")
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter--;
                  if (counter <= 0) {
                    counter = 0;
                  }
                });
                print("Contador decrementado: $counter");
              }, 
              child: Text("Decrementar")
            )
          ],
        ),
      );
    }
  }



/* ESTADOS GLOBALES */
  class MainGlobalApp extends StatelessWidget {
    const MainGlobalApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: "Estados Globales",
        home: TaskPage(),
      );
    }
  }

  // --------------------------------------------------------------
  //                      Gestión de tareas
  // --------------------------------------------------------------
  class TaskPage extends StatelessWidget {
    const TaskPage({super.key});

    @override
    Widget build(BuildContext context) {
      return ChangeNotifierProvider(
        create: (context) => TasksNotifier(),
        builder: (context, child) {
          return Consumer<TasksNotifier>(
            builder: (context, tasksNotifier, child) {
              return Scaffold(
                appBar: AppBar(title: Text("Tareas")),
                // Lista de tareas
                body: ListView.builder(
                  itemCount: tasksNotifier.tasks.length,
                  // Cada tarea con opción de eliminar
                  itemBuilder: (context, index) {
                    final task = tasksNotifier.tasks[index];
                    return ListTile(
                      title: Text(task.title), 
                      subtitle: Text(task.description),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => tasksNotifier.removeTask(task),
                      ),
                    );
                  },
                ),
                floatingActionButton: FloatingActionButton(
                  onPressed: () {
                    showDialog(
                      context: context, 
                      builder: (BuildContext context) {
                        return NewTaskDialog(notifier: tasksNotifier);
                      }
                    );
                  },
                  child: Icon(Icons.add),
                ),
              );
            },
          );
        },
      );
    }
  }

  class NewTaskDialog extends StatefulWidget {
    const NewTaskDialog({super.key, required this.notifier});
    final TasksNotifier notifier;

    @override
    State<NewTaskDialog> createState() => _NewTaskDialogState();
  }

  class _NewTaskDialogState extends State<NewTaskDialog> {
    get notifier => widget.notifier;
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    @override
    Widget build(BuildContext context) {
      return AlertDialog(
        title: Text("Nueva Tarea"),
        content: Column(
          children: [
            TextField(controller: titleController, decoration: InputDecoration(labelText: "Título")),
            TextField(controller: descriptionController, decoration: InputDecoration(labelText: "Descripción")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            }, 
            child: Text("Cancelar")
          ),
          TextButton(
            onPressed: () {
              notifier.addTask(Task(
                DateTime.now().toString(), 
                titleController.text, 
                descriptionController.text
              ));
              Navigator.of(context).pop();
            }, 
            child: Text("Crear")
          )
        ],
      );
    }
  }

  class TasksNotifier extends ChangeNotifier {
    List<Task> tasks = [];

    void addTask(Task task) {
      tasks.add(task);
      notifyListeners();
    }

    void removeTask(Task task) {
      tasks.removeWhere((t) => t.id == task.id);
      notifyListeners();
    }
   }

   class Task {
     final String id;
     final String title;
     final String description;

     Task(this.id, this.title, this.description);
   }