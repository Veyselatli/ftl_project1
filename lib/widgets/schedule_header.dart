import 'package:flutter/material.dart';

class ScheduleHeader extends StatelessWidget {
  final List<String> days;
  final double headerHeight;
  final double leftPaneWidth;
  final double colWidth;
  final ScrollController topH;

  const ScheduleHeader({
    super.key,
    required this.days,
    required this.headerHeight,
    required this.leftPaneWidth,
    required this.colWidth,
    required this.topH,
  });

  @override
  Widget build(BuildContext context) {
    const double timeBandH = 24;

    return Row(
      children: [
        Container(
          width: leftPaneWidth,
          height: headerHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              right: BorderSide(color: Colors.grey.shade300),
              bottom: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: topH,
            scrollDirection: Axis.horizontal,
            child: Row(
              children: days.map((d) {
                return Container(
                  width: colWidth,
                  height: headerHeight,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      right: BorderSide(color: Colors.grey.shade300),
                      bottom: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Text(d, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        height: timeBandH,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: const [
                            _TimeTick('0600'),
                            _TimeTick('1200'),
                            _TimeTick('1800'),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

class _TimeTick extends StatelessWidget {
  final String label;
  const _TimeTick(this.label);
  @override
  Widget build(BuildContext context) {
    return Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w600));
  }
}
