// lib/widgets/menus/ops_menu.dart
import 'package:flutter/material.dart';
import '../../app/app_shell.dart';
import '../../constants/nav_indices.dart';

class OpsMenu extends StatefulWidget {
  const OpsMenu({super.key});

  @override
  State<OpsMenu> createState() => _OpsMenuState();
}

class _OpsMenuState extends State<OpsMenu> {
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
            child: Text('OPS',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        );
      },
      menuChildren: [
        MenuItemButton(
          onPressed: () => AppShell.of(context).go(pageOpsTable),
          child: const Text('TABLE'),
        ),
        MenuItemButton(
          onPressed: () => AppShell.of(context).go(pageOpsCalendar),
          child: const Text('CALENDAR'),
        ),
        MenuItemButton(
          onPressed: () => AppShell.of(context).go(pageOpsTimeline),
          child: const Text('TIMELINE'),
        ),
        MenuItemButton(
          onPressed: () => AppShell.of(context).go(pageOpsHomeBaseHandling),
          child: const Text('Home Base Handling Request'),
        ),
        SubmenuButton(
          child: const Text('Refueling'),
          menuChildren: [
            MenuItemButton(
              onPressed: () => AppShell.of(context).go(pageOpsRefuelingNew),
              child: const Text('New Refueling'),
            ),
            MenuItemButton(
              onPressed: () => AppShell.of(context).go(pageOpsRefuelingLogs),
              child: const Text('Unrefueled Logs'),
            ),
          ],
        ),
        MenuItemButton(
          onPressed: () => AppShell.of(context).go(pageOpsFuelPrices),
          child: const Text('Fuel prices'),
        ),
        MenuItemButton(
          onPressed: () => AppShell.of(context).go(pageOpsCustomAirports),
          child: const Text('Custom airports'),
        ),
      ],
    );
  }
}
