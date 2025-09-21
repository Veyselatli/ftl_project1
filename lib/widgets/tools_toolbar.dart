import 'package:flutter/material.dart';
import 'ui_helpers.dart';

class ToolsToolbar extends StatelessWidget {
  final double height;
  const ToolsToolbar({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FB),
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
          dateField('FROM:', '10 Sep 2025'),
          const SizedBox(width: 10),
          dateField('TO:', '16 Sep 2025'),
          const SizedBox(width: 12),
          outlinedSmall('NOW'),
          const SizedBox(width: 6),
          iconBtn(Icons.arrow_back),
          const SizedBox(width: 6),
          iconBtn(Icons.arrow_forward),
          const SizedBox(width: 8),
          searchField(hint: 'Search'),
          const SizedBox(width: 8),
          disabledBtn('PUBLISH'),
          const SizedBox(width: 10),
          const Icon(Icons.flight, size: 18, color: Colors.black54),
          const SizedBox(width: 6),
          outlinedSmall('AIRCRAFT'),
          const SizedBox(width: 6),
          segmented(['Schedule', 'IMPORT'], selectedIndex: 0),
          const SizedBox(width: 8),
          SizedBox(
            width: 160,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'all',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
              ),
            ),
          ),
          const SizedBox(width: 16),
          primaryBtn('CREATE NEW VERSION'),
          const SizedBox(width: 12),
          const Icon(Icons.more_horiz),
        ],
      ),
    ),
    );
  }
}
