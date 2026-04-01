import 'package:flutter/material.dart';

void main() {
runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
theme: ThemeData(
fontFamily: 'sans-serif',
),
home: const TodoPage(),
);
}
}

class TodoPage extends StatefulWidget {
const TodoPage({super.key});

@override
State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
final List<Map<String, dynamic>> todos = [];
final TextEditingController controller = TextEditingController();

void addTodo() {
if (controller.text.trim().isNotEmpty) {
setState(() {
todos.add({
"text": controller.text.trim(),
"done": false,
});
controller.clear();
});
}
}

void removeTodo(int index) {
setState(() {
todos.removeAt(index);
});
}

void toggleTodo(int index) {
setState(() {
todos[index]["done"] = !todos[index]["done"];
});
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFF0F172A),
body: SafeArea(
child: Column(
children: [
Padding(
padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
"AllDone+",
style: TextStyle(
color: Colors.white,
fontSize: 30,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 6),
Text(
"Plan your day, one task at a time",
style: TextStyle(
color: Colors.white.withOpacity(0.7),
fontSize: 14,
),
),
const SizedBox(height: 20),
Row(
children: [
Expanded(
child: Container(
decoration: BoxDecoration(
color: const Color(0xFF1E293B),
borderRadius: BorderRadius.circular(16),
),
child: TextField(
controller: controller,
onSubmitted: (value) => addTodo(),
style: const TextStyle(color: Colors.white),
decoration: InputDecoration(
hintText: "Add a new task...",
hintStyle: TextStyle(
color: Colors.white.withOpacity(0.5),
),
border: InputBorder.none,
contentPadding: const EdgeInsets.symmetric(
horizontal: 16,
vertical: 18,
),
),
),
),
),
const SizedBox(width: 12),
GestureDetector(
onTap: addTodo,
child: Container(
width: 56,
height: 56,
decoration: BoxDecoration(
color: const Color(0xFF22C55E),
borderRadius: BorderRadius.circular(18),
),
child: const Icon(
Icons.add,
color: Colors.white,
size: 28,
),
),
),
],
),
],
),
),
Expanded(
child: todos.isEmpty
? Center(
child: Text(
"No tasks yet.\nStart by adding one.",
textAlign: TextAlign.center,
style: TextStyle(
color: Colors.white.withOpacity(0.6),
fontSize: 16,
),
),
)
: ListView.builder(
padding: const EdgeInsets.all(20),
itemCount: todos.length,
itemBuilder: (context, index) {
final todo = todos[index];
final bool isDone = todo["done"];

return Container(  
                      margin: const EdgeInsets.only(bottom: 14),  
                      padding: const EdgeInsets.symmetric(  
                        horizontal: 14,  
                        vertical: 14,  
                      ),  
                      decoration: BoxDecoration(  
                        color: isDone  
                            ? const Color(0xFF163D2A)  
                            : const Color(0xFF1E293B),  
                        borderRadius: BorderRadius.circular(18),  
                      ),  
                      child: Row(  
                        children: [  
                          GestureDetector(  
                            onTap: () => toggleTodo(index),  
                            child: Container(  
                              width: 26,  
                              height: 26,  
                              decoration: BoxDecoration(  
                                color: isDone  
                                    ? const Color(0xFF22C55E)  
                                    : Colors.transparent,  
                                border: Border.all(  
                                  color: isDone  
                                      ? const Color(0xFF22C55E)  
                                      : Colors.white54,  
                                  width: 2,  
                                ),  
                                borderRadius: BorderRadius.circular(8),  
                              ),  
                              child: isDone  
                                  ? const Icon(  
                                      Icons.check,  
                                      size: 18,  
                                      color: Colors.white,  
                                    )  
                                  : null,  
                            ),  
                          ),  
                          const SizedBox(width: 14),  
                          Expanded(  
                            child: Text(  
                              todo["text"],  
                              style: TextStyle(  
                                color: isDone  
                                    ? Colors.white70  
                                    : Colors.white,  
                                fontSize: 16,  
                                decoration: isDone  
                                    ? TextDecoration.lineThrough  
                                    : TextDecoration.none,  
                              ),  
                            ),  
                          ),  
                          IconButton(  
                            onPressed: () => removeTodo(index),  
                            icon: const Icon(  
                              Icons.close,  
                              color: Colors.white70,  
                            ),  
                          ),  
                        ],  
                      ),  
                    );  
                  },  
                ),  
        ),  
      ],  
    ),  
  ),  
);

}
}