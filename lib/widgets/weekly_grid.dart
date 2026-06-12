import 'package:flutter/material.dart';

typedef WeeklyGridCellTap =
    void Function(String cellKey, String hour, String day);

class WeeklyGrid extends StatelessWidget {
  final String? selectedCellKey;
  final WeeklyGridCellTap onCellTap;
  final WeeklyGridCellTap? onCellDoubleTap;

  const WeeklyGrid({
    super.key,
    required this.selectedCellKey,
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
                          height: 48,
                          color:
                              isSelected
                                  ? Colors.blue.shade400
                                  : Colors.transparent,
                          child: Center(
                            child: Text(
                              '',
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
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
