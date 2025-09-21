import 'package:flutter/material.dart';
import 'widgets/add_hil_dialog.dart';

/// MX ▸ Hold Item List
/// - Üst toolbar (182 days aralığı, oklar, Today, Sort By, Aircraft, Filter)
/// - Ekrana TAM sığan responsive grid (yatay overflow yok)
/// - Alt yeşil "ADD NEW HIL" butonu (AddHilDialog açar)
class MxHoldItemListPage extends StatefulWidget {
  const MxHoldItemListPage({super.key, this.showTopBar = false});
  final bool showTopBar;

  @override
  State<MxHoldItemListPage> createState() => _MxHoldItemListPageState();
}

class _MxHoldItemListPageState extends State<MxHoldItemListPage> {
  // Toolbar state
  DateTime rangeStart = DateTime(2025, 9, 13);
  int rangeDays = 182; // görselde 182 days
  String sortBy = '—';

  DateTime get rangeEnd => rangeStart.add(Duration(days: rangeDays));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          if (widget.showTopBar) _fakeTopBar(),
          _Toolbar(
            title:
                '$rangeDays days   ${_fmt(rangeStart)} – ${_fmt(rangeEnd)}',
            sortBy: sortBy,
            onPrev: () => setState(() =>
                rangeStart = rangeStart.subtract(Duration(days: rangeDays))),
            onNext: () =>
                setState(() => rangeStart = rangeStart.add(Duration(days: rangeDays))),
            onToday: () {
              final now = DateTime.now();
              setState(() => rangeStart = DateTime(now.year, now.month, now.day));
            },
            onSortByChanged: (v) => setState(() => sortBy = v),
            onAircraft: () {},
            onFilter: () {},
            onClose: () {},
          ),
          const Divider(height: 1),

          // === Responsive tablo ===
          Expanded(
            child: LayoutBuilder(
              builder: (ctx, c) {
                // Sütun minimum genişlikleri (px) – görseldeki sırayla
                final mins = <double>[
                  120, // HIL Item No.
                  120, // MEL Item No.
                  80,  // ACFT
                  90,  // Date
                  90,  // Limit
                  150, // Extension Due Date
                  110, // Date C/W
                  400, // Discrepancy Description
                  110, // Flight Limit.
                  90,  // Status
                  80,  // Action
                ];

                final totalMin = mins.fold<double>(0, (s, e) => s + e);
                final w = c.maxWidth;
                final scale = (w / totalMin).clamp(0.6, 2.0); // çok dar/geniş güvenlik
                final cols = mins.map((e) => e * scale).toList();

                const hHeader = 28.0;
                const hRow = 40.0;
                final border = Border.all(color: const Color(0xFFE0E6EF));

                Row header() => Row(children: [
                      _head('HIL Item No.', cols[0], hHeader, border),
                      _head('MEL Item No.', cols[1], hHeader, border),
                      _head('ACFT', cols[2], hHeader, border),
                      _head('Date', cols[3], hHeader, border),
                      _head('Limit', cols[4], hHeader, border),
                      _head('Extension Due Date', cols[5], hHeader, border),
                      _head('Date C/W', cols[6], hHeader, border),
                      _head('Discrepancy Description', cols[7], hHeader, border),
                      _head('Flight Limit.', cols[8], hHeader, border),
                      _head('Status', cols[9], hHeader, border),
                      _head('Action', cols[10], hHeader, border),
                    ]);

                // Şimdilik boş veri (liste kaynağı bağlanınca doldur)
                final items = <_HilRow>[];

                Widget dataRow(_HilRow r) => Row(children: [
                      _cellText(r.hilItem, cols[0], hRow, border),
                      _cellText(r.melItem, cols[1], hRow, border),
                      _cellText(r.acft, cols[2], hRow, border),
                      _cellText(r.date, cols[3], hRow, border),
                      _cellText(r.limit, cols[4], hRow, border),
                      _cellText(r.extDue, cols[5], hRow, border),
                      _cellText(r.dateCW, cols[6], hRow, border),
                      _cellText(r.desc, cols[7], hRow, border, maxLines: 2),
                      _cellText(r.flightLimit, cols[8], hRow, border),
                      _cellText(r.status, cols[9], hRow, border),
                      _cell(
                        width: cols[10],
                        height: hRow,
                        border: border,
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.edit, size: 18),
                          tooltip: 'Edit',
                        ),
                      ),
                    ]);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    header(),
                    const Divider(height: 0),
                    Expanded(
                      child: items.isEmpty
                          ? Container(color: Colors.white) // boş görünüm
                          : ListView.separated(
                              itemCount: items.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 0),
                              itemBuilder: (_, i) => dataRow(items[i]),
                            ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Alt buton
          Container(
            padding: const EdgeInsets.all(10),
            alignment: Alignment.centerLeft,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFF2BB673),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onPressed: () => showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const AddHilDialog(),
              ),
              child: const Text('ADD NEW HIL'),
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(DateTime d) {
    const m = [
      'Jan','Feb','Mar','Apr','May','Jun','Jul',
      'Aug','Sep','Oct','Nov','Dec'
    ];
    return '${d.day} ${m[d.month - 1]}, ${d.year}';
  }

  Widget _fakeTopBar() => Container(
        height: 50,
        color: const Color(0xFF1E6BA8),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: const Text(
          'MX ▸ Hold Item List',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      );

  // ---- grid helpers
  Widget _head(String t, double w, double h, Border border) => _cell(
        width: w,
        height: h,
        border: border,
        child: Center(
          child: Text(
            t,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
          ),
        ),
      );

  Widget _cellText(
    String t,
    double w,
    double h,
    Border border, {
    int maxLines = 1,
  }) =>
      _cell(
        width: w,
        height: h,
        border: border,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              t,
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      );

  Widget _cell({
    required double width,
    required double height,
    Border? border,
    Widget? child,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.white, border: border),
      child: child,
    );
  }
}

/* ------------------------------ Toolbar ------------------------------ */

class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.title,
    required this.sortBy,
    required this.onPrev,
    required this.onNext,
    required this.onToday,
    required this.onSortByChanged,
    required this.onAircraft,
    required this.onFilter,
    required this.onClose,
  });

  final String title;
  final String sortBy;
  final VoidCallback onPrev, onNext, onToday, onAircraft, onFilter, onClose;
  final ValueChanged<String> onSortByChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFFF4F8FF),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          // tarih aralığı
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(width: 12),
          IconButton(onPressed: onPrev, icon: const Icon(Icons.chevron_left)),
          IconButton(onPressed: onNext, icon: const Icon(Icons.chevron_right)),
          const SizedBox(width: 6),
          TextButton.icon(
            onPressed: onToday,
            icon: const Icon(Icons.today, size: 18),
            label: const Text('TODAY'),
            style: _tbStyle(),
          ),
          const SizedBox(width: 16),

          // Sort By
          const Text('Sort By  '),
          SizedBox(
            height: 32,
            width: 160,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: sortBy,
                isDense: true,
                onChanged: (v) => onSortByChanged(v ?? '—'),
                items: const ['—', 'Date', 'ACFT', 'Status']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
              ),
            ),
          ),
          const SizedBox(width: 12),
          TextButton.icon(
            onPressed: onAircraft,
            icon: const Icon(Icons.airplanemode_active, size: 18),
            label: const Text('AIRCRAFT'),
            style: _tbStyle(),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: onFilter,
            icon: const Icon(Icons.filter_list, size: 18),
            label: const Text('FILTER'),
            style: _tbStyle(),
          ),

          const Spacer(),
          IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
        ],
      ),
    );
  }

  ButtonStyle _tbStyle() => TextButton.styleFrom(
        foregroundColor: Colors.black87,
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        side: BorderSide(color: Colors.grey.shade300),
      );
}

/* ---------------------------- Dummy data model ---------------------------- */

class _HilRow {
  const _HilRow({
    this.hilItem = '',
    this.melItem = '',
    this.acft = '',
    this.date = '',
    this.limit = '',
    this.extDue = '',
    this.dateCW = '',
    this.desc = '',
    this.flightLimit = '',
    this.status = '',
  });

  final String hilItem;
  final String melItem;
  final String acft;
  final String date;
  final String limit;
  final String extDue;
  final String dateCW;
  final String desc;
  final String flightLimit;
  final String status;
}
