import 'package:flutter/material.dart';

import '../data/appointment.dart';

class AppointmentPopup extends StatefulWidget {
  final String hour;
  final String day;
  final String cellKey;
  final Appointment? initialAppointment;
  final void Function(Appointment appointment) onSave;
  final VoidCallback onClose;

  const AppointmentPopup({
    super.key,
    required this.hour,
    required this.day,
    required this.cellKey,
    this.initialAppointment,
    required this.onSave,
    required this.onClose,
  });

  @override
  State<AppointmentPopup> createState() => _AppointmentPopupState();
}

class _AppointmentPopupState extends State<AppointmentPopup> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialAppointment != null) {
      _titleController.text = widget.initialAppointment!.title;
      _descriptionController.text = widget.initialAppointment!.description;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveAppointment() {
    final appointment = Appointment(
      title:
          _titleController.text.trim().isEmpty
              ? 'Neuer Termin'
              : _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      day: widget.day,
      hour: widget.hour,
      cellKey: widget.cellKey,
    );

    widget.onSave(appointment);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: SizedBox(
        width: 360,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.initialAppointment == null
                        ? 'Termin erstellen'
                        : 'Termin bearbeiten',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: widget.onClose,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('Tag: ${widget.day}'),
              Text('Uhrzeit: ${widget.hour}'),
              const SizedBox(height: 12),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Titel'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Beschreibung'),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: widget.onClose,
                    child: const Text('Abbrechen'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _saveAppointment,
                    child: const Text('Speichern'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
