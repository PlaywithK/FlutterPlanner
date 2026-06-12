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
        child: SingleChildScrollView(
          child: DataTable(
            columnSpacing: 20,
            columns: [
              const DataColumn(label: Text("Zeit")),
              ...days.map(
                (day) => DataColumn(
                  label: Container(
                    color: Colors.grey.shade200,
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      day,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
            rows:
                hours.map((hour) {
                  return DataRow(
                    cells: [
                      DataCell(Text(hour)),
                      ...List.generate(
                        7,
                        (index) => DataCell(
                          Container(
                            width: 80,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey,
                                width: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }
}
