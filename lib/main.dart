import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wochenplaner',
      debugShowCheckedModeBanner: false,
      home: const WeekPlannerScreen(),
    );
  }
}

class WeekPlannerScreen extends StatelessWidget {
  const WeekPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final days = [
      "Montag",
      "Dienstag",
      "Mittwoch",
      "Donnerstag",
      "Freitag",
      "Samstag",
      "Sonntag",
    ];

    final hours = List.generate(
      18,
      (index) => "${(index + 6).toString().padLeft(2, '0')}:00",
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Wochenplaner")),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Table(
            border: TableBorder.all(color: Colors.grey.shade300, width: 1),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            defaultColumnWidth: const FixedColumnWidth(120),
            columnWidths: const {
              0: FixedColumnWidth(80),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: Colors.grey.shade200),
                children: [
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      'Zeit',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  ...days.map(
                    (day) => Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        day,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              ...hours.asMap().entries.map(
                (entry) {
                  final index = entry.key;
                  final hour = entry.value;
                  return TableRow(
                    decoration: BoxDecoration(
                      color: index.isEven ? Colors.white : Colors.grey.shade50,
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(hour),
                      ),
                      ...List.generate(
                        days.length,
                        (_) => const SizedBox(
                          height: 48,
                          child: Center(child: Text('')),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
