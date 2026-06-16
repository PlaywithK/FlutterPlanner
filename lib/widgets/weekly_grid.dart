import 'package:flutter/material.dart';

import '../data/appointment.dart';

typedef WeeklyGridCellTap =
    void Function(String cellKey, String hour, String day);

class WeeklyGrid extends StatelessWidget {
  final String? selectedCellKey;
  final List<Appointment> appointments;
  final WeeklyGridCellTap onCellTap;
  final WeeklyGridCellTap? onCellDoubleTap;

  const WeeklyGrid({
    super.key,
    required this.selectedCellKey,
    required this.appointments,
    required this.onCellTap,
    this.onCellDoubleTap,
  });

  static const _days = [
    'Montag',
    'Dienstag',
    'Mittwoch',
    'Donnerstag',
    'Freitag',
    'Samstag',
    'Sonntag',
  ];

  static List<String> get _hours => List.generate(
    18,
    (index) => '${(index + 6).toString().padLeft(2, '0')}:00',
  );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Table(
          border: TableBorder.all(color: Colors.grey.shade300, width: 1),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          defaultColumnWidth: const FixedColumnWidth(120),
          columnWidths: const {0: FixedColumnWidth(80)},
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
                ..._days.map(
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
            ..._hours.asMap().entries.map((entry) {
              final hourIndex = entry.key;
              final hour = entry.value;
              return TableRow(
                decoration: BoxDecoration(
                  color: hourIndex.isEven ? Colors.white : Colors.grey.shade50,
                ),
                children: [
                  Padding(padding: const EdgeInsets.all(12), child: Text(hour)),
                  ..._days.asMap().entries.map((dayEntry) {
                    final dayIndex = dayEntry.key;
                    final day = dayEntry.value;
                    final cellKey = '$hourIndex-$dayIndex';
                    final isSelected = selectedCellKey == cellKey;

                    final appointmentIndex = appointments.indexWhere(
                      (appointment) => appointment.cellKey == cellKey,
                    );
                    final Appointment? appointment =
                        appointmentIndex != -1
                            ? appointments[appointmentIndex]
                            : null;

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: (_) => onCellTap(cellKey, hour, day),
                      onDoubleTap:
                          onCellDoubleTap != null
                              ? () => onCellDoubleTap!(cellKey, hour, day)
                              : null,
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Container(
                          height: 72,
                          decoration: BoxDecoration(
                            color:
                                appointment != null
                                    ? isSelected
                                        ? Colors.blue.shade400
                                        : Colors.blue.shade100
                                    : isSelected
                                    ? Colors.blue.shade400
                                    : Colors.transparent,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child:
                              appointment == null
                                  ? const SizedBox.shrink()
                                  : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        appointment.title,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color:
                                              isSelected
                                                  ? Colors.white
                                                  : Colors.blue.shade900,
                                        ),
                                      ),
                                      if (appointment.description.isNotEmpty)
                                        const SizedBox(height: 4),
                                      if (appointment.description.isNotEmpty)
                                        Text(
                                          appointment.description,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color:
                                                isSelected
                                                    ? Colors.white70
                                                    : Colors.blue.shade800,
                                          ),
                                        ),
                                    ],
                                  ),
                        ),
                      ),
                    );
                  }),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
