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

class WeekPlannerScreen extends StatefulWidget {
  const WeekPlannerScreen({super.key});

  @override
  State<WeekPlannerScreen> createState() => _WeekPlannerScreenState();
}

class _WeekPlannerScreenState extends State<WeekPlannerScreen> {
  Map<String, String>? selectedCell;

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
                  final hourIndex = entry.key;
                  final hour = entry.value;
                  return TableRow(
                    decoration: BoxDecoration(
                      color:
                          hourIndex.isEven ? Colors.white : Colors.grey.shade50,
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(hour),
                      ),
                      ...days.asMap().entries.map(
                        (dayEntry) {
                          final dayIndex = dayEntry.key;
                          final day = dayEntry.value;
                          final cellKey =
                              "$hourIndex-$dayIndex";
                          final isSelected = selectedCell?["key"] == cellKey;

                          return InkWell(
                            onTap: () {
                              setState(() {
                                selectedCell = {
                                  "key": cellKey,
                                  "hour": hour,
                                  "day": day,
                                };
                              });
                            },
                            child: Container(
                              height: 48,
                              color: isSelected
                                  ? Colors.blue.shade400
                                  : Colors.transparent,
                              child: Center(
                                child: Text(
                                  '',
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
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
