// lib/widgets/app_topbar.dart
import 'package:flutter/material.dart';

import '../app/app_shell.dart';
import '../constants/nav_indices.dart';
import 'ui_helpers.dart';

// Ayrı menü bileşenleri
import 'menus/sched_menu.dart';
import 'menus/ops_menu.dart';
import 'menus/crew_menu.dart';
import 'menus/mx_menu.dart';
import 'menus/reports_menu.dart';

/// Üst mavi bar (Leon benzeri)
class AppTopBar extends StatelessWidget {
  final double height;
  const AppTopBar({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: const Color(0xFF1E6BA8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          // Sol taraftaki üst sekmeler / menüler
          const SchedMenu(),
          const SizedBox(width: 8),

          topTab('SALES'),

          const OpsMenu(),
          const SizedBox(width: 8),

          const CrewMenu(),
          const SizedBox(width: 8),

          const MxMenu(),
          const SizedBox(width: 8),

          const ReportsMenu(),
          const SizedBox(width: 8),

          topTab('PHONEBOOK'),
          topTab('OWNER BOARD'),

          const Spacer(),

          // Sağ ikonlar ve kullanıcı pili
          iconCircle(Icons.public),
          const SizedBox(width: 12),
          iconCircle(Icons.call),
          const SizedBox(width: 12),

          // ⚙️ Settings ikonu — Admin/Settings paneline götürür
          InkWell(
            onTap: () => AppShell.of(context).go(pageSettingsAdmin),
            borderRadius: BorderRadius.circular(16),
            child: iconCircle(Icons.settings),
          ),
          const SizedBox(width: 16),

          userPill('FIRAT TANIR', 'ARC', 'ADMIN'),
          const SizedBox(width: 12),
          powerCircle(),
        ],
      ),
    );
  }
}
