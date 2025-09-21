// lib/widgets/menus/sched_menu.dart
import 'package:flutter/material.dart';
import '../../app/app_shell.dart';
import '../../constants/nav_indices.dart';

class SchedMenu extends StatelessWidget {
  const SchedMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'SCHED',
      offset: const Offset(0, 36),
      onSelected: (value) {
        final shell = AppShell.of(context);
        if (value == 'sched') {
          shell.go(pageSched);
        } else if (value == 'fleet') {
          shell.go(pageFleetPlanning);
        }
      },
      itemBuilder: (ctx) => const [
        PopupMenuItem(value: 'sched', child: Text('Sched')),
        PopupMenuItem(value: 'fleet', child: Text('Fleet planning')),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF2BB673),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Text(
          'SCHED',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
