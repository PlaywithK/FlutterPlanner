import 'package:flutter/material.dart';

import '../widgets/weekly_grid.dart';
import '../widgets/appointment_popup.dart';

class WeekPlannerScreen extends StatefulWidget {
  const WeekPlannerScreen({super.key});

  @override
  State<WeekPlannerScreen> createState() => _WeekPlannerScreenState();
}

class _WeekPlannerScreenState extends State<WeekPlannerScreen> {
  String? selectedCellKey;
  OverlayEntry? _overlayEntry;

  void _removeOverlay() {
    if (_overlayEntry != null) {
      try {
        _overlayEntry!.remove();
      } catch (_) {}
      _overlayEntry = null;
    }
  }

  void _handleCellTap(String cellKey, String hour, String day) {
    setState(() {
      selectedCellKey = cellKey;
    });
  }

  void _handleCellDoubleTap(String cellKey, String hour, String day) {
    _showCreateAppointmentOverlay(cellKey, hour, day);
  }

  void _showCreateAppointmentOverlay(String cellKey, String hour, String day) {
    _overlayEntry?.remove();

    final entry = OverlayEntry(
      builder: (context) {
        return Material(
          color: Colors.black54,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              _removeOverlay();
            },
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: AppointmentPopup(
                  hour: hour,
                  day: day,
                  onClose: () {
                    _removeOverlay();
                  },
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context)?.insert(entry);
    _overlayEntry = entry;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wochenplaner')),
      body: WeeklyGrid(
        selectedCellKey: selectedCellKey,
        onCellTap: _handleCellTap,
        onCellDoubleTap: _handleCellDoubleTap,
      ),
    );
  }
}
