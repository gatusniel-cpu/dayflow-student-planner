import 'package:flutter/material.dart';

void main() => runApp(const DayflowApp());

class PlannerTask {
  PlannerTask(this.title, this.date, this.time);
  final String title;
  final DateTime date;
  final TimeOfDay time;
  bool done = false;
}

class DayflowApp extends StatelessWidget {
  const DayflowApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Dayflow', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF557B69)), scaffoldBackgroundColor: const Color(0xFFF7F8F5)),
    home: const PlannerHome(),
  );
}

class PlannerHome extends StatefulWidget {
  const PlannerHome({super.key});
  @override
  State<PlannerHome> createState() => _PlannerHomeState();
}

class _PlannerHomeState extends State<PlannerHome> {
  int tab = 0;
  String filter = 'All';
  final titleController = TextEditingController();
  DateTime chosenDate = DateTime.now();
  TimeOfDay chosenTime = const TimeOfDay(hour: 9, minute: 0);
  final List<PlannerTask> tasks = [
    PlannerTask('Review lecture notes', DateTime.now(), const TimeOfDay(hour: 9, minute: 0)),
    PlannerTask('Finish project outline', DateTime.now(), const TimeOfDay(hour: 13, minute: 30)),
    PlannerTask('Read chapter 4', DateTime.now().add(const Duration(days: 1)), const TimeOfDay(hour: 16, minute: 0)),
  ];
  final Map<String, bool> habits = {'Read for 20 minutes': true, 'Review class notes': false, 'Plan tomorrow': false};
  final noteController = TextEditingController(text: 'Keep your focus on what matters today.');
  final goalController = TextEditingController(text: 'Build a steady study routine');

  String dayLabel(DateTime d) {
    final n = DateTime.now();
    if (d.year == n.year && d.month == n.month && d.day == n.day) return 'Today';
    if (d.year == n.year && d.month == n.month && d.day == n.day + 1) return 'Tomorrow';
    return d.month.toString() + '/' + d.day.toString() + '/' + d.year.toString();
  }

  List<PlannerTask> get visibleTasks {
    final list = tasks.where((t) => filter == 'All' || (filter == 'Pending' ? !t.done : t.done)).toList();
    list.sort((a,b) => a.date.compareTo(b.date));
    return list;
  }

  Future<void> addTask() async {
    titleController.clear();
    chosenDate = DateTime.now();
    chosenTime = const TimeOfDay(hour: 9, minute: 0);
    final saved = await showModalBottomSheet<bool>(
      context: context, isScrollControlled: true,
      builder: (sheet) => StatefulBuilder(builder: (context, refresh) => Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('New task', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          TextField(controller: titleController, autofocus: true, decoration: const InputDecoration(hintText: 'What do you need to do?')),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () async {
              final d = await showDatePicker(context: context, initialDate: chosenDate, firstDate: DateTime(2020), lastDate: DateTime(2035));
              if (d != null) refresh(() => chosenDate = d);
            }, child: Text(dayLabel(chosenDate)))),
            const SizedBox(width: 8),
            Expanded(child: OutlinedButton(onPressed: () async {
              final t = await showTimePicker(context: context, initialTime: chosenTime);
              if (t != null) refresh(() => chosenTime = t);
            }, child: Text(chosenTime.format(context)))),
          ]),
          const SizedBox(height: 14),
          SizedBox(width: double.infinity, child: FilledButton(onPressed: () {
            if (titleController.text.trim().isNotEmpty) Navigator.pop(sheet, true);
          }, child: const Text('Save task'))),
        ]),
      )),
    );
    if (saved == true && titleController.text.trim().isNotEmpty) {
      setState(() => tasks.add(PlannerTask(titleController.text.trim(), chosenDate, chosenTime)));
    }
  }

  void openTask(PlannerTask task) => showModalBottomSheet(context: context, builder: (context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(task.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      Text(dayLabel(task.date) + ' · ' + task.time.format(context)),
      const SizedBox(height: 18),
      FilledButton(onPressed: () { setState(() => task.done = !task.done); Navigator.pop(context); }, child: Text(task.done ? 'Mark pending' : 'Mark complete')),
      TextButton.icon(onPressed: () { setState(() => tasks.remove(task)); Navigator.pop(context); }, icon: const Icon(Icons.delete_outline), label: const Text('Delete task')),
    ]),
  ));

  Widget taskTile(PlannerTask task) => Card(
    child: ListTile(
      leading: Checkbox(value: task.done, onChanged: (v) => setState(() => task.done = v ?? false)),
      title: Text(task.title, style: TextStyle(decoration: task.done ? TextDecoration.lineThrough : null)),
      subtitle: Text(dayLabel(task.date) + ' · ' + task.time.format(context)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => openTask(task),
    ),
  );

  Widget homePage() {
    final done = tasks.where((t) => t.done).length;
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('DAYFLOW', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800, color: Color(0xFF557B69))),
      const SizedBox(height: 24),
      Text(DateTime.now().toString().substring(0,10), style: const TextStyle(color: Colors.black54)),
      const Text('Make today count.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
      const SizedBox(height: 18),
      Card(color: const Color(0xFFE8EFE8), child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('YOUR DAILY PROGRESS', style: TextStyle(fontSize: 11, letterSpacing: 1.5)),
        const SizedBox(height: 8),
        Text(done.toString() + ' of ' + tasks.length.toString() + ' tasks complete', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        LinearProgressIndicator(value: tasks.isEmpty ? 0 : done / tasks.length),
      ]))),
      const SizedBox(height: 20),
      Row(children: [const Expanded(child: Text("Today's tasks", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold))), TextButton(onPressed: () => setState(() => tab = 1), child: const Text('See all'))]),
      ...tasks.where((t) => dayLabel(t.date) == 'Today').map(taskTile),
      const SizedBox(height: 16),
      const Text('Small habits', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      ...habits.keys.map((h) => CheckboxListTile(value: habits[h], onChanged: (v) => setState(() => habits[h] = v ?? false), title: Text(h), controlAffinity: ListTileControlAffinity.leading)),
      const Text('A note to yourself', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      TextField(controller: noteController, maxLines: 2),
      const SizedBox(height: 14),
      const Text('Your focus', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      TextField(controller: goalController),
    ]);
  }

  Widget tasksPage() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Your tasks', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
    const SizedBox(height: 16),
    SegmentedButton<String>(segments: const [ButtonSegment(value: 'All', label: Text('All')), ButtonSegment(value: 'Pending', label: Text('Pending')), ButtonSegment(value: 'Completed', label: Text('Done'))], selected: {filter}, onSelectionChanged: (v) => setState(() => filter = v.first)),
    const SizedBox(height: 14),
    if (visibleTasks.isEmpty) const Text('No tasks here yet.'),
    ...visibleTasks.map(taskTile),
  ]);

  Widget schedulePage() {
    final ordered = tasks.toList()..sort((a,b) => a.date.compareTo(b.date));
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Schedule', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      ...ordered.map((t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(padding: const EdgeInsets.only(top: 12), child: Text(dayLabel(t.date), style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF557B69)))),
        taskTile(t),
      ])),
    ]);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: IndexedStack(index: tab, children: [homePage(), tasksPage(), schedulePage()])),
    floatingActionButton: FloatingActionButton.extended(onPressed: addTask, icon: const Icon(Icons.add), label: const Text('Add task')),
    bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v), destinations: const [
      NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
      NavigationDestination(icon: Icon(Icons.checklist_outlined), label: 'Tasks'),
      NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'Schedule'),
    ]),
  );
}
