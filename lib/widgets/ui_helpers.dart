import 'package:flutter/material.dart';

// Üst mavi bar yardımcıları
Widget topTab(String text, {bool isActive = false}) {
  return Container(
    margin: const EdgeInsets.only(right: 8),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: isActive ? const Color(0xFF2BB673) : Colors.transparent,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.9),

        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

Widget iconCircle(IconData icon) {
  return Container(
    width: 30, height: 30,
    decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
    child: Icon(icon, size: 18, color: Colors.white),
  );
}

Widget powerCircle() {
  return Container(
    width: 30, height: 30,
    decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
    child: const Icon(Icons.power_settings_new, size: 18, color: Colors.white),
  );
}

Widget userPill(String name, String org, String trial) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(16)),
    child: Row(
      children: [
        const Icon(Icons.person, color: Colors.white, size: 16),
        const SizedBox(width: 6),
        Text(name, style: const TextStyle(color: Colors.white)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(4)),
          child: Text(org, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
        const SizedBox(width: 8),
        Text(trial, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    ),
  );
}

// Toolbar yardımcıları
Widget dateField(String label, String value) {
  return Row(
    children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      const SizedBox(width: 6),
      SizedBox(
        width: 140,
        child: TextField(
          readOnly: true,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            hintText: value,
            suffixIcon: const Icon(Icons.calendar_today, size: 16),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
          ),
        ),
      ),
    ],
  );
}

Widget searchField({String? hint}) {
  return SizedBox(
    width: 180,
    child: TextField(
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        hintText: hint,
        prefixIcon: const Icon(Icons.search, size: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      ),
    ),
  );
}

Widget outlinedSmall(String text) {
  return OutlinedButton(
    onPressed: () {},
    style: OutlinedButton.styleFrom(
      minimumSize: const Size(0, 36),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    ),
    child: Text(text),
  );
}

Widget disabledBtn(String text) {
  return OutlinedButton(
    onPressed: null,
    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 36)),
    child: Text(text),
  );
}

Widget primaryBtn(String text) {
  return ElevatedButton(
    onPressed: () {},
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF7CC043),
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 36),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    ),
    child: Text(text),
  );
}

Widget iconBtn(IconData icon) {
  return OutlinedButton(
    onPressed: () {},
    style: OutlinedButton.styleFrom(minimumSize: const Size(36, 36), padding: EdgeInsets.zero),
    child: Icon(icon, size: 18),
  );
}

Widget segmented(List<String> items, {required int selectedIndex}) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade400),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(items.length, (i) {
        final selected = i == selectedIndex;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? Colors.white : const Color(0xFFEFF6FB),
            border: i == 0 ? null : Border(left: BorderSide(color: Colors.grey.shade400)),
          ),
          child: Text(items[i], style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
        );
      }),
    ),
  );
}
