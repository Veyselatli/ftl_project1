// lib/widgets/menus/mx_menu.dart
import 'package:flutter/material.dart';
import '../../app/app_shell.dart';
import '../../constants/nav_indices.dart';

class MxMenu extends StatefulWidget {
  const MxMenu({super.key});

  @override
  State<MxMenu> createState() => _MxMenuState();
}

class _MxMenuState extends State<MxMenu> {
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
            child: Text('MX',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        );
      },
      menuChildren: [
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageMxFleet), child: const Text('Fleet')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageMxFleetDocuments), child: const Text('Fleet Documents')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageMxScheduledMaintenance), child: const Text('Scheduled Maintenance')),
        MenuItemButton(onPressed: () => AppShell.of(context).go(pageMxHoldItemList), child: const Text('Hold Item List')),
      ],
    );
  }
}
