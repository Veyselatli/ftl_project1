import 'package:flutter/material.dart';
import 'shared.dart';

class RightRailPanel extends StatelessWidget {
  const RightRailPanel({
    super.key,
    required this.railIndex,
    required this.onIndexChanged,

    // trip bindings
    required this.tripNo,
    required this.status,
    required this.onStatus,
    required this.type,
    required this.onType,
    required this.isCommercial,
    required this.onCommercial,
    required this.client,
    required this.assignee,
    required this.marketplace,
    required this.onMarketplace,
    required this.mvtTo,
    required this.tag,
    required this.notes,
    required this.supInfo,
  });

  final int railIndex;
  final ValueChanged<int> onIndexChanged;

  // trip
  final TextEditingController tripNo;
  final String status;
  final ValueChanged<String> onStatus;
  final String type;
  final ValueChanged<String> onType;
  final bool isCommercial;
  final ValueChanged<bool> onCommercial;
  final TextEditingController client;
  final TextEditingController assignee;
  final String marketplace;
  final ValueChanged<String> onMarketplace;
  final TextEditingController mvtTo;
  final TextEditingController tag;
  final TextEditingController notes;
  final TextEditingController supInfo;

  static const _tabLabels = [
    'CHECKLIST','FLIGHT','TRIP','CREW','PAX','W&B','FUEL','FPL & L','ACFT'
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF4F8FF),
        border: Border(left: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          const EdgeLabel(text: 'RIGHT OVERLOADED BY 8 PAXES'),
          const VerticalDivider(width: 1),
          NavigationRail(
            selectedIndex: railIndex,
            backgroundColor: const Color(0xFFF4F8FF),
            onDestinationSelected: onIndexChanged,
            labelType: NavigationRailLabelType.all,
            minWidth: 56,
            selectedIconTheme: const IconThemeData(color: Color(0xFF1E6BA8)),
            selectedLabelTextStyle: const TextStyle(
              color: Color(0xFF1E6BA8),
              fontWeight: FontWeight.w700,
            ),
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.checklist),      label: Text('CHECKLIST')),
              NavigationRailDestination(icon: Icon(Icons.flight_takeoff), label: Text('FLIGHT')),
              NavigationRailDestination(icon: Icon(Icons.assignment),     label: Text('TRIP')),
              NavigationRailDestination(icon: Icon(Icons.groups),         label: Text('CREW')),
              NavigationRailDestination(icon: Icon(Icons.event_seat),     label: Text('PAX')),
              NavigationRailDestination(icon: Icon(Icons.scale),          label: Text('W&B')),
              NavigationRailDestination(icon: Icon(Icons.local_gas_station), label: Text('FUEL')),
              NavigationRailDestination(icon: Icon(Icons.map),            label: Text('FPL & L')),
              NavigationRailDestination(icon: Icon(Icons.airplanemode_active), label: Text('ACFT')),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: railIndex == 2 ? _TripTab(
                tripNo: tripNo,
                status: status,
                onStatus: onStatus,
                type: type,
                onType: onType,
                isCommercial: isCommercial,
                onCommercial: onCommercial,
                client: client,
                assignee: assignee,
                marketplace: marketplace,
                onMarketplace: onMarketplace,
                mvtTo: mvtTo,
                tag: tag,
                notes: notes,
                supInfo: supInfo,
              ) : Center(
                child: Text(
                  _tabLabels[railIndex],
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ---------------- TRIP sekmesi ---------------- */

class _TripTab extends StatelessWidget {
  const _TripTab({
    required this.tripNo,
    required this.status,
    required this.onStatus,
    required this.type,
    required this.onType,
    required this.isCommercial,
    required this.onCommercial,
    required this.client,
    required this.assignee,
    required this.marketplace,
    required this.onMarketplace,
    required this.mvtTo,
    required this.tag,
    required this.notes,
    required this.supInfo,
  });

  final TextEditingController tripNo;
  final String status;
  final ValueChanged<String> onStatus;
  final String type;
  final ValueChanged<String> onType;
  final bool isCommercial;
  final ValueChanged<bool> onCommercial;
  final TextEditingController client;
  final TextEditingController assignee;
  final String marketplace;
  final ValueChanged<String> onMarketplace;
  final TextEditingController mvtTo;
  final TextEditingController tag;
  final TextEditingController notes;
  final TextEditingController supInfo;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FieldRow(
            left: Labeled(
              'Trip No',
              TextField(
                controller: tripNo,
                decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
              ),
            ),
            right: Row(
              children: [
                Expanded( // 🔧 her biri yarım genişlik alsın
                  child: Labeled(
                    'Status',
                    DropdownSimple<String>(
                      value: status,
                      items: const ['Confirmed', 'Pending', 'Cancelled'],
                      onChanged: (v) => onStatus(v ?? status),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Labeled(
                    'Type',
                    DropdownSimple<String>(
                      value: type,
                      items: const ['PAX Charter', 'Cargo', 'Ferry'],
                      onChanged: (v) => onType(v ?? type),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            value: isCommercial,
            onChanged: (v) => onCommercial(v ?? false),
            title: const Text('Commercial'),
            controlAffinity: ListTileControlAffinity.leading,
          ),
          Labeled(
            'Client',
            TextField(
              controller: client,
              decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
            ),
          ),
          const SizedBox(height: 6),
          Labeled(
            'Customer Service Assignee',
            TextField(
              controller: assignee,
              decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
            ),
          ),
          const SizedBox(height: 6),
          Labeled(
            'Marketplace',
            DropdownSimple<String>(
              value: marketplace,
              items: const ['--', 'Avinode', 'Other'],
              onChanged: (v) => onMarketplace(v ?? marketplace),
            ),
          ),
          const SizedBox(height: 6),
          Labeled(
            'Take off and landing emails',
            TextField(
              controller: mvtTo,
              decoration: const InputDecoration(
                isDense: true,
                border: OutlineInputBorder(),
                hintText: 'Send MVT to...',
              ),
            ),
          ),
          const SizedBox(height: 6),
          Labeled(
            'Add tag',
            TextField(
              controller: tag,
              decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
            ),
          ),
          const SizedBox(height: 6),
          Labeled(
            'Notes',
            SizedBox(
              height: 120,
              child: TextField(
                controller: notes,
                maxLines: null,
                expands: true,
                decoration:
                    const InputDecoration(isDense: true, border: OutlineInputBorder()),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Labeled(
            'Trip Supplementary Info.',
            SizedBox(
              height: 100,
              child: TextField(
                controller: supInfo,
                maxLines: null,
                expands: true,
                decoration:
                    const InputDecoration(isDense: true, border: OutlineInputBorder()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
