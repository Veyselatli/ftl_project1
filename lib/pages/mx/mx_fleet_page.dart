import 'package:flutter/material.dart';

/// MX ▸ Fleet – Leon benzeri tablo ekranı (mock data)
/// AppShell'den `AppShell.of(context).go(pageMxFleet)` ile çağrılır.
class MxFleetPage extends StatefulWidget {
  const MxFleetPage({super.key, this.showTopBar = false});
  final bool showTopBar;

  @override
  State<MxFleetPage> createState() => _MxFleetPageState();
}

class _MxFleetPageState extends State<MxFleetPage> {
  // ---------- Filtre durumları ----------
  String status = 'All';
  String acmi = 'All';
  DateTime tahTacDate = DateTime(2025, 9, 13);
  String sourceFlights = 'Available';

  // ---------- Sıralama ----------
  int? sortColumnIndex;
  bool sortAscending = true;

  // ---------- Mock veri ----------
  final List<_AircraftRow> rows = [
    _AircraftRow(type: 'E55P', serial: '', reg: 'T7-EWET', yom: '-', satPhone: '-', selcal: '-', dfn: '', mtow: '8415 kg', cap: 1, status: 'Active', acmi: 'NonACMI', base: 'Main', tah: '-', tahLimit: '-', tac: '-', tacLimit: '-', dateLimit: '-', engines: '', color: const Color(0xFF7AD36B)),
    _AircraftRow(type: 'H25B', serial: '', reg: 'TC-ACA', yom: '-', satPhone: '-', selcal: '-', dfn: '', mtow: '12700 kg', cap: 1, status: 'Active', acmi: 'NonACMI', base: 'Main', tah: '-', tahLimit: '-', tac: '-', tacLimit: '-', dateLimit: '-', engines: '', color: const Color(0xFFF4A261)),
    _AircraftRow(type: 'GL5T', serial: '', reg: 'TC-ARC', yom: '-', satPhone: '-', selcal: '-', dfn: '', mtow: '41957 kg', cap: 1, status: 'Active', acmi: 'NonACMI', base: 'Main', tah: '-', tahLimit: '-', tac: '-', tacLimit: '-', dateLimit: '-', engines: '', color: const Color(0xFFBEB7FF)),
    _AircraftRow(type: 'H25B', serial: '', reg: 'TC-ARD', yom: '-', satPhone: '-', selcal: '-', dfn: '', mtow: '12701 kg', cap: 1, status: 'Active', acmi: 'NonACMI', base: 'Main', tah: '-', tahLimit: '-', tac: '-', tacLimit: '-', dateLimit: '-', engines: '', color: const Color(0xFFFFD166)),
    _AircraftRow(type: 'GLEX', serial: '', reg: 'TC-FRK', yom: '-', satPhone: '-', selcal: '-', dfn: '', mtow: '44452 kg', cap: 1, status: 'Active', acmi: 'NonACMI', base: 'Main', tah: '-', tahLimit: '-', tac: '-', tacLimit: '-', dateLimit: '-', engines: '', color: const Color(0xFFA0E7E5)),
  ];

  // Uygulanan filtreye göre görünür liste (şimdilik status/acmi basit eşleşme)
  List<_AircraftRow> get filtered {
    return rows.where((r) {
      final okStatus = status == 'All' || r.status == status;
      final okAcmi = acmi == 'All' || r.acmi == acmi;
      return okStatus && okAcmi;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final header = _TopToolbar(
      status: status,
      acmi: acmi,
      date: tahTacDate,
      sourceFlights: sourceFlights,
      onStatusChanged: (v) => setState(() => status = v),
      onAcmiChanged: (v) => setState(() => acmi = v),
      onDateChanged: (v) => setState(() => tahTacDate = v),
      onSourceChanged: (v) => setState(() => sourceFlights = v),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          if (widget.showTopBar) _fakeTopBar(),
          header,
          const Divider(height: 1),
          Expanded(
            child: _FleetTable(
              rows: filtered,
              sortColumnIndex: sortColumnIndex,
              sortAscending: sortAscending,
              onSort: (col, asc) {
                setState(() {
                  sortColumnIndex = col;
                  sortAscending = asc;
                  _sortBy(col, asc);
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  void _sortBy(int columnIndex, bool asc) {
    int cmp(String a, String b) => asc ? a.compareTo(b) : b.compareTo(a);

    switch (columnIndex) {
      case 0: filtered.sort((a,b)=>cmp(a.type, b.type)); break;
      case 1: filtered.sort((a,b)=>cmp(a.serial, b.serial)); break;
      case 2: filtered.sort((a,b)=>cmp(a.reg, b.reg)); break; // Registration
      case 7: filtered.sort((a,b)=>cmp(a.mtow, b.mtow)); break;
      case 10: filtered.sort((a,b)=>cmp(a.status, b.status)); break;
      default: break;
    }
  }

  // sadece önizleme için (AppShell zaten gerçek topbarı gösteriyor)
  Widget _fakeTopBar() => Container(
        height: 50,
        color: const Color(0xFF1E6BA8),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: const Text('MX ▸ Fleet', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      );
}

/* ---------------------------- üst araç çubuğu ---------------------------- */

class _TopToolbar extends StatelessWidget {
  const _TopToolbar({
    required this.status,
    required this.acmi,
    required this.date,
    required this.sourceFlights,
    required this.onStatusChanged,
    required this.onAcmiChanged,
    required this.onDateChanged,
    required this.onSourceChanged,
  });

  final String status;
  final String acmi;
  final DateTime date;
  final String sourceFlights;

  final ValueChanged<String> onStatusChanged;
  final ValueChanged<String> onAcmiChanged;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<String> onSourceChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFFF4F8FF),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          _iconButton(Icons.airplanemode_active, 'AIRCRAFT', onTap: () {}),
          const SizedBox(width: 12),

          _label('Status:'),
          _drop(
            value: status,
            items: const ['All', 'Active', 'Inactive', 'Maintenance'],
            onChanged: onStatusChanged,
          ),
          const SizedBox(width: 10),

          _label('ACMI:'),
          _drop(
            value: acmi,
            items: const ['All', 'ACMI', 'NonACMI'],
            onChanged: onAcmiChanged,
          ),
          const SizedBox(width: 10),

          _label('TAH/TAC Date:'),
          _dateField(context, date, onDateChanged),
          const SizedBox(width: 10),

          _label('TAH/TAC Source Flights:'),
          _drop(
            value: sourceFlights,
            items: const ['Available', 'All flights'],
            onChanged: onSourceChanged,
          ),

          const Spacer(),
        ],
      ),
    );
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(right: 6),
        child: Text(t, style: const TextStyle(fontWeight: FontWeight.w600)),
      );

  Widget _drop({
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return SizedBox(
      height: 32,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          onChanged: (v) => v != null ? onChanged(v) : null,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        ),
      ),
    );
  }

  Widget _dateField(BuildContext context, DateTime d, ValueChanged<DateTime> onChanged) {
    final controller = TextEditingController(text: _fmt(d));
    return SizedBox(
      width: 130,
      height: 32,
      child: TextField(
        controller: controller,
        readOnly: true,
        decoration: const InputDecoration(
          isDense: true,
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        ),
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: d,
            firstDate: DateTime(2010),
            lastDate: DateTime(2035),
          );
          if (picked != null) onChanged(picked);
        },
      ),
    );
  }

  Widget _iconButton(IconData icon, String label, {VoidCallback? onTap}) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: Colors.black87,
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        side: BorderSide(color: Colors.grey.shade300),
      ),
    );
  }

  String _fmt(DateTime d) {
    const months = [
      'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }
}

/* ---------------------------- tablo ---------------------------- */

class _FleetTable extends StatefulWidget {
  const _FleetTable({
    required this.rows,
    required this.sortColumnIndex,
    required this.sortAscending,
    required this.onSort,
  });

  final List<_AircraftRow> rows;
  final int? sortColumnIndex;
  final bool sortAscending;
  final void Function(int columnIndex, bool ascending) onSort;

  @override
  State<_FleetTable> createState() => _FleetTableState();
}

class _FleetTableState extends State<_FleetTable> {
  final ScrollController _hCtrl = ScrollController();

  @override
  void dispose() {
    _hCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final table = DataTable(
      headingRowHeight: 34,
      dataRowMinHeight: 40,
      dataRowMaxHeight: 44,
      sortColumnIndex: widget.sortColumnIndex,
      sortAscending: widget.sortAscending,
      columns: [
        _col('Aircraft Type', onSort: (asc) => widget.onSort(0, asc)),
        _col('Serial Number', onSort: (asc) => widget.onSort(1, asc)),
        _col('Registration', onSort: (asc) => widget.onSort(2, asc)),
        _col('YOM'),
        _col('Sat Phone'),
        _col('SELCAL'),
        _col('Default flight number'),
        _col('MTOW', numeric: true, onSort: (asc) => widget.onSort(7, asc)),
        _col('Capacity', numeric: true),
        _col('Status', onSort: (asc) => widget.onSort(10, asc)),
        _col('ACMI'),
        _col('Base'),
        _col('TAH'),
        _col('TAH Limit'),
        _col('TAC'),
        _col('TAC Limit'),
        _col('Date Limit'),
        _col('Engines'),
        _col('Actions'),
      ],
      rows: widget.rows.map((r) => _row(context, r)).toList(),
    );

    // Yatay ve dikey scroll
    return Scrollbar(
      controller: _hCtrl,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: _hCtrl,
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 1400),
          child: SingleChildScrollView(
            child: table,
          ),
        ),
      ),
    );
  }

  DataColumn _col(String label, {bool numeric = false, void Function(bool asc)? onSort}) {
    return DataColumn(
      numeric: numeric,
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      onSort: onSort == null ? null : (i, asc) => onSort(asc),
    );
  }

  DataRow _row(BuildContext context, _AircraftRow r) {
    // solda ince renk şeridi
    Widget side = Container(width: 4, height: 28, color: r.color);

    return DataRow(
      cells: [
        DataCell(Row(children: [side, const SizedBox(width: 6), Text(r.type)])),
        DataCell(Text(r.serial)),
        DataCell(Text(r.reg)),
        DataCell(Text(r.yom)),
        DataCell(Text(r.satPhone)),
        DataCell(Text(r.selcal)),
        DataCell(Text(r.dfn)),
        DataCell(Text(r.mtow)),
        DataCell(Text('${r.cap}')),
        DataCell(Text(r.status)),
        DataCell(Text(r.acmi)),
        DataCell(Text(r.base)),
        DataCell(Text(r.tah)),
        DataCell(Text(r.tahLimit)),
        DataCell(Text(r.tac)),
        DataCell(Text(r.tacLimit)),
        DataCell(Text(r.dateLimit)),
        DataCell(Text(r.engines)),
        DataCell(Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text('Details'),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.edit, size: 18),
              tooltip: 'Edit',
            ),
          ],
        )),
      ],
    );
  }
}

/* ---------------------------- model ---------------------------- */

class _AircraftRow {
  _AircraftRow({
    required this.type,
    required this.serial,
    required this.reg,
    required this.yom,
    required this.satPhone,
    required this.selcal,
    required this.dfn,
    required this.mtow,
    required this.cap,
    required this.status,
    required this.acmi,
    required this.base,
    required this.tah,
    required this.tahLimit,
    required this.tac,
    required this.tacLimit,
    required this.dateLimit,
    required this.engines,
    required this.color,
  });

  final String type;
  final String serial;
  final String reg;
  final String yom;
  final String satPhone;
  final String selcal;
  final String dfn;
  final String mtow;
  final int cap;
  final String status;
  final String acmi;
  final String base;
  final String tah;
  final String tahLimit;
  final String tac;
  final String tacLimit;
  final String dateLimit;
  final String engines;
  final Color color;
}
