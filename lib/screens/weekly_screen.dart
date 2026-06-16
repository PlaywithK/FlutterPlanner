import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../data/appointment.dart';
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
  late Box<Appointment> _appointmentBox;
  List<Appointment> _appointments = [];

  @override
  void initState() {
    super.initState();
    _appointmentBox = Hive.box<Appointment>('appointments');
    _loadAppointments();
  }

  void _loadAppointments() {
    setState(() {
      _appointments = _appointmentBox.values.toList();
    });
  }

  void _saveAppointment(Appointment appointment) {
    _appointmentBox.put(appointment.cellKey, appointment);
    _loadAppointments();
    _removeOverlay();
  }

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

    final Appointment? existingAppointment = _appointmentBox.get(cellKey);

    final entry = OverlayEntry(
      builder: (context) {
        return Material(
          color: Colors.black54,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _removeOverlay,
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: AppointmentPopup(
                  cellKey: cellKey,
                  hour: hour,
                  day: day,
                  initialAppointment: existingAppointment,
                  onSave: _saveAppointment,
                  onClose: _removeOverlay,
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(entry);
    _overlayEntry = entry;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wochenplaner')),
      body: WeeklyGrid(
        selectedCellKey: selectedCellKey,
        appointments: _appointments,
        onCellTap: _handleCellTap,
        onCellDoubleTap: _handleCellDoubleTap,
      ),
    );
  }
}
