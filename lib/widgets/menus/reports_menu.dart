// lib/widgets/menus/reports_menu.dart
import 'package:flutter/material.dart';
import '../../app/app_shell.dart';
import '../../constants/nav_indices.dart';

class ReportsMenu extends StatefulWidget {
  const ReportsMenu({super.key});

  @override
  State<ReportsMenu> createState() => _ReportsMenuState();
}

class _ReportsMenuState extends State<ReportsMenu> {
  final MenuController _menuCtrl = MenuController();

  void _openCrewReport(BuildContext context, String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Open report: $name')),
    );
  }

  void _openFlightsStatsReport(BuildContext context, String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Open report: $name')),
    );
  }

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
            child: Text('REPORTS',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        );
      },
      menuChildren: [
        MenuItemButton(
          onPressed: () => AppShell.of(context).go(pageReportsWizard),
          child: const Text('REPORT WIZARD'),
        ),
        SubmenuButton(
          child: const Text('Crew'),
          menuChildren: [
            MenuItemButton(onPressed: () => AppShell.of(context).go(pageReportsCrewBlockTimeByFunction), child: const Text('Block Time by Function')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Block Time'), child: const Text('Crew Block Time')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Days'), child: const Text('Crew Days')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Members'), child: const Text('Crew Members')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Staffing Plan'), child: const Text('Crew Staffing Plan')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Currency'), child: const Text('Crew Currency')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Currency Summary'), child: const Text('Crew Currency Summary')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Apis data'), child: const Text('Apis data')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Duty'), child: const Text('Crew Duty')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Crew Duty by Route'), child: const Text('Crew Duty by Route')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Roster and Duty'), child: const Text('Roster and Duty')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Roster Robustness'), child: const Text('Roster Robustness')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'FTL Sheet'), child: const Text('FTL Sheet')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'FTL Violations'), child: const Text('FTL Violations')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Lunch and Dinner'), child: const Text('Lunch and Dinner')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Per Diems'), child: const Text('Per Diems')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Flights by Crew Member'), child: const Text('Flights by Crew Member')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Days Outside Homebase'), child: const Text('Days Outside Homebase')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'SAFTE-FAST'), child: const Text('SAFTE-FAST')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Salary by Aircraft'), child: const Text('Salary by Aircraft')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Work Time'), child: const Text('Work Time')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Check in Out'), child: const Text('Check in Out')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Logbook'), child: const Text('Logbook')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Logbook export'), child: const Text('Logbook export')),
            MenuItemButton(onPressed: () => _openCrewReport(context, 'Duty Account History'), child: const Text('Duty Account History')),
          ],
        ),
        SubmenuButton(
          child: const Text('Flights Statistics'),
          menuChildren: [
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Aircraft Flights'), child: const Text('Aircraft Flights')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Acft Block Time by Month'), child: const Text('Acft Block Time by Month')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Cancelled Flights'), child: const Text('Cancelled Flights')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Cargo'), child: const Text('Cargo')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'PAX by Route'), child: const Text('PAX by Route')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Schedule'), child: const Text('Schedule')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Sum of flights'), child: const Text('Sum of flights')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Top Destinations'), child: const Text('Top Destinations')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Flights Status'), child: const Text('Flights Status')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'International & Domestic Flights'), child: const Text('International & Domestic Flights')),
            MenuItemButton(onPressed: () => _openFlightsStatsReport(context, 'Network Departures'), child: const Text('Network Departures')),
          ],
        ),
        SubmenuButton(
          child: const Text('MX'),
          menuChildren: [
            MenuItemButton(onPressed: () => AppShell.of(context).go(pageReportsMx), child: const Text('Open')),
          ],
        ),
        SubmenuButton(
          child: const Text('OPS'),
          menuChildren: [
            MenuItemButton(onPressed: () => AppShell.of(context).go(pageReportsOps), child: const Text('Open')),
          ],
        ),
        SubmenuButton(
          child: const Text('Reports for Authorities'),
          menuChildren: [
            MenuItemButton(onPressed: () => AppShell.of(context).go(pageReportsAuthorities), child: const Text('Open')),
          ],
        ),
        SubmenuButton(
          child: const Text('Sales'),
          menuChildren: [
            MenuItemButton(onPressed: () => AppShell.of(context).go(pageReportsSales), child: const Text('Open')),
          ],
        ),
        SubmenuButton(
          child: const Text('Custom'),
          menuChildren: [
            MenuItemButton(onPressed: () => AppShell.of(context).go(pageReportsCustom), child: const Text('Open')),
          ],
        ),
        SubmenuButton(
          child: const Text('Leon'),
          menuChildren: [
            MenuItemButton(onPressed: () => AppShell.of(context).go(pageReportsLeon), child: const Text('Open')),
          ],
        ),
      ],
    );
  }
}
