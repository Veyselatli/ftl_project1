import 'package:flutter/material.dart';
import '../models/aircraft_row.dart';

class AircraftLeftCell extends StatelessWidget {
  final AircraftRow row;
  final bool showDivider;
  const AircraftLeftCell({super.key, required this.row, required this.showDivider});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.grey.shade300),
          bottom: BorderSide(color: showDivider ? Colors.grey.shade300 : Colors.transparent),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 6),
            child: Text(row.groupTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
          Text(row.reg,  style: const TextStyle(color: Colors.black87)),
          const SizedBox(height: 2),
          Text(row.type, style: const TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}
