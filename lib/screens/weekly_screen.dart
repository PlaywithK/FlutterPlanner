import 'package:flutter/material.dart';

import '../widgets/weekly_grid.dart';

class WeekPlannerScreen extends StatefulWidget {
  const WeekPlannerScreen({super.key});

  @override
  State<WeekPlannerScreen> createState() => _WeekPlannerScreenState();
}

class _WeekPlannerScreenState extends State<WeekPlannerScreen> {
  String? selectedCellKey;

  void _handleCellTap(String cellKey, String hour, String day) {
    setState(() {
      selectedCellKey = cellKey;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wochenplaner')),
      body: WeeklyGrid(
        selectedCellKey: selectedCellKey,
        onCellTap: _handleCellTap,
      ),
    );
  }
}