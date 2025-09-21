import 'package:flutter/material.dart';

/// Reports Wizard page (mock UI similar to Leon)
class ReportsWizardPage extends StatelessWidget {
  const ReportsWizardPage({super.key, this.showTopBar = false});
  final bool showTopBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          if (showTopBar)
            Container(
              height: 50,
              color: const Color(0xFF1E6BA8),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: const Text('REPORTS — Report Wizard',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          Expanded(
            child: Row(
              children: [
                // Main content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _TopFilters(),
                      const Divider(height: 1),
                      // Your saved reports section
                      _SectionHeader(
                        title: 'Your saved reports',
                        rightColumns: const ['Scope', 'Category', 'Visibility', 'Last modified', 'Tags'],
                      ),
                      Expanded(
                        flex: 2,
                        child: Container(
                          color: Colors.white,
                        ),
                      ),
                      // Leon reports sub header toolbar
                      const _LeonSubHeader(),
                      const Divider(height: 1),
                      // Shared by Leon table
                      const _LeonSharedTable(),
                      // Bottom bar
                      Container(
                        padding: const EdgeInsets.all(10),
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFF2BB673),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                          ),
                          onPressed: () {},
                          child: const Text('ADD REPORT'),
                        ),
                      ),
                    ],
                  ),
                ),
                // Right ordered reports panel
                Container(
                  width: 340,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF4FB),
                    border: Border(left: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        alignment: Alignment.centerLeft,
                        child: const Text('Ordered reports',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                      const Divider(height: 1),
                      const Expanded(
                        child: SizedBox(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopFilters extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FB),
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          _dropdownButton('My reports'),
          const SizedBox(width: 8),
          _searchField('Type to search'),
          const SizedBox(width: 8),
          _dropdownButton('Category: all'),
          const SizedBox(width: 16),
          const Icon(Icons.filter_alt, size: 18, color: Colors.black54),
          const SizedBox(width: 4),
          const Text('FILTER', style: TextStyle(fontWeight: FontWeight.w600)),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _dropdownButton(String text) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(minimumSize: const Size(140, 36)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text),
          const SizedBox(width: 6),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }

  Widget _searchField(String hint) {
    return SizedBox(
      width: 220,
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search, size: 18),
          isDense: true,
          hintText: hint,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.rightColumns});
  final String title;
  final List<String> rightColumns;

  @override
  Widget build(BuildContext context) {
    const rightWidths = [90.0, 120.0, 110.0, 130.0, 100.0];
    return Container(
      height: 42,
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
          for (int i = 0; i < rightColumns.length; i++)
            Container(
              width: rightWidths[i],
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(left: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Text(
                rightColumns[i],
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}

class _LeonSubHeader extends StatelessWidget {
  const _LeonSubHeader();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFFE8F0FA),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Text('Leon reports', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(width: 12),
          Expanded(child: _searchBox()),
          const SizedBox(width: 8),
          _categoryBox(),
        ],
      ),
    );
  }

  Widget _searchBox() {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search, size: 18),
        isDense: true,
        hintText: 'Type to search',
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
  }

  Widget _categoryBox() {
    return SizedBox(
      width: 180,
      child: OutlinedButton(
        onPressed: () {},
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Category: all'),
            Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }
}

class _LeonSharedTable extends StatelessWidget {
  const _LeonSharedTable();

  @override
  Widget build(BuildContext context) {
    final rows = _sampleRows();
    const colWidths = [
      null, // title flexible
      90.0, // scope
      140.0, // category
      150.0, // last modified
      120.0, // tags
    ];

    Widget headerCell(String t, double? w) => Container(
          width: w,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFFF7FAFF),
            border: Border(
              top: BorderSide(color: Colors.grey.shade300),
              bottom: BorderSide(color: Colors.grey.shade300),
            ),
          ),
          child: Text(t, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
        );

    Widget dataCell(String t, double? w, {FontWeight? fw, Color? color}) => Container(
          width: w,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
          ),
          child: Text(t,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, fontWeight: fw ?? FontWeight.w500, color: color)),
        );

    return Expanded(
      flex: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // caption
          Container(
            height: 36,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: const Text('Reports shared by Leon',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
          // header row
          Row(children: [
            Expanded(child: headerCell('Name', null)),
            headerCell('Scope', colWidths[1]),
            headerCell('Category', colWidths[2]),
            headerCell('Last modified', colWidths[3]),
            headerCell('Tags', colWidths[4]),
          ]),
          // body
          Expanded(
            child: ListView.builder(
              itemCount: rows.length,
              itemBuilder: (_, i) {
                final r = rows[i];
                return Row(children: [
                  Expanded(
                    child: dataCell(r.name, null, fw: FontWeight.w600, color: const Color(0xFF1E6BA8)),
                  ),
                  dataCell(r.scope, colWidths[1]),
                  dataCell(r.category, colWidths[2]),
                  dataCell(r.lastModified, colWidths[3]),
                  dataCell(r.tags, colWidths[4]),
                ]);
              },
            ),
          ),
        ],
      ),
    );
  }

  List<_ReportRow> _sampleRows() => const [
        _ReportRow('Fuel Consumption', 'Flight', 'OPS', '3 Sep 2025 12:12', ''),
        _ReportRow('Flight Watch Summary', 'Flight', 'OPS', '3 Sep 2025 12:12', ''),
        _ReportRow('Network Departures', 'Flight', 'Flight Statistics', '3 Sep 2025 12:12', ''),
        _ReportRow('Skywise last 7 days', 'Flight', 'OPS', '3 Sep 2025 12:12', ''),
        _ReportRow('Skywise Future Flights', 'Flight', 'OPS', '3 Sep 2025 12:12', ''),
        _ReportRow('Fuel Differences', 'Flight', 'OPS', '3 Sep 2025 12:12', ''),
        _ReportRow('Crew Duty Overview', 'Crew', 'Crew', '3 Sep 2025 12:12', ''),
        _ReportRow('Monthly Flight Hours', 'Flight', 'OPS', '3 Sep 2025 12:12', ''),
        _ReportRow('Maintenance Forecast', 'MX', 'MX', '3 Sep 2025 12:12', ''),
        _ReportRow('AOG Events', 'OPS', 'OPS', '3 Sep 2025 12:12', ''),
      ];
}

class _ReportRow {
  final String name;
  final String scope;
  final String category;
  final String lastModified;
  final String tags;
  const _ReportRow(this.name, this.scope, this.category, this.lastModified, this.tags);
}

