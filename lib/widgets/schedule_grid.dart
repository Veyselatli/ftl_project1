import 'package:flutter/material.dart';

class ScheduleGrid extends StatelessWidget {
  final List<String> days;
  final int rowCount;
  final double rowHeight;
  final double colWidth;
  final ScrollController rightV;
  final ScrollController gridH;

  const ScheduleGrid({
    super.key,
    required this.days,
    required this.rowCount,
    required this.rowHeight,
    required this.colWidth,
    required this.rightV,
    required this.gridH,
  });

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: gridH,
      thumbVisibility: true,
      // UYARI düzeltildi: gereksiz tür kontrolü yok
      notificationPredicate: (notif) => notif.metrics.axis == Axis.horizontal,
      child: SingleChildScrollView(
        controller: gridH,
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: colWidth * days.length,
          child: Scrollbar(
            controller: rightV,
            thumbVisibility: true,
            child: ListView.builder(
              controller: rightV,
              itemCount: rowCount,
              itemExtent: rowHeight,
              itemBuilder: (context, rowIndex) {
                final isAlt = rowIndex.isOdd;
                return Row(
                  children: List.generate(days.length, (colIndex) {
                    final bg = isAlt
                        ? (colIndex.isOdd ? const Color(0xFFF5F5F5) : const Color(0xFFFAFAFA))
                        : (colIndex.isOdd ? const Color(0xFFFAFAFA) : const Color(0xFFF5F5F5));
                    return Container(
                      width: colWidth,
                      height: rowHeight,
                      decoration: BoxDecoration(
                        color: bg,
                        border: Border(
                          right: BorderSide(color: Colors.grey.shade300),
                          bottom: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
