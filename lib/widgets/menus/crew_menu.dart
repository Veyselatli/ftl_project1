// lib/widgets/menus/crew_menu.dart
import 'package:flutter/material.dart';
import '../../app/app_shell.dart';
import '../../constants/nav_indices.dart';

class CrewMenu extends StatefulWidget {
  const CrewMenu({super.key});

  @override
  State<CrewMenu> createState() => _CrewMenuState();
}

class _CrewMenuState extends State<CrewMenu> {
  final MenuController _menuCtrl = MenuController();

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      controller: _menuCtrl,
      builder: (context, controller, child) {
        return InkWell(
          onTap: () => controller.isOpen ? controller.close() : controller.open(),
          borderRadius: BorderRadius.circular(4),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Text('CREW',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        );
      },
      menuChildren: [
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewTimeline), child: const Text('TIMELINE')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewCalendar), child: const Text('CALENDAR')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewQualification), child: const Text('QUALIFICATION')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewPositioning), child: const Text('POSITIONING')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewEndorsementsConfig), child: const Text('Endorsements Configuration')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewWorkSchedule), child: const Text('Work Schedule')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewPerDiems), child: const Text('Per Diems')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewMySchedule), child: const Text('My Schedule')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewMyLogbook), child: const Text('My Logbook')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageCrewMyLogbookExport), child: const Text('My Logbook export')),
      ],
    );
  }
}
