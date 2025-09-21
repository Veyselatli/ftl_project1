import 'package:flutter/material.dart';

class TopStrip extends StatelessWidget {
  const TopStrip({super.key, required this.onClose});
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FB),
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          _chip('NEW TRIP', selected: true),
          const SizedBox(width: 8),
          _chip('UTC'),
          const SizedBox(width: 6),
          _chip('LT'),
          const SizedBox(width: 12),
          const Text('SHOW CANCELLED FLIGHTS'),
          const SizedBox(width: 6),
          _chip('YES'),
          const SizedBox(width: 4),
          _chip('NO', selected: true),
          const Spacer(),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close),
            splashRadius: 18,
          ),
        ],
      ),
    );
  }

  static Widget _chip(String label, {bool selected = false}) {
    final bg = selected ? const Color(0xFF2BB673) : const Color(0xFFF6FAFF);
    final border = selected ? const Color(0xFF2BB673) : Colors.grey.shade300;
    final fg = selected ? Colors.white : Colors.black87;
    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(label, style: TextStyle(color: fg, fontSize: 12)),
    );
  }
}
