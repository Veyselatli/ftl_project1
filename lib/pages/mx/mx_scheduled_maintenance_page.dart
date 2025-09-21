// lib/pages/mx/mx_scheduled_maintenance_page.dart
import 'package:flutter/material.dart';
import 'widgets/add_maintenance_dialog.dart';


class MxScheduledMaintenancePage extends StatefulWidget {
  const MxScheduledMaintenancePage({super.key, this.showTopBar = false});
  final bool showTopBar;

  @override
  State<MxScheduledMaintenancePage> createState() =>
      _MxScheduledMaintenancePageState();
}

class _MxScheduledMaintenancePageState
    extends State<MxScheduledMaintenancePage> {
  // Toolbar state
  DateTime rangeStart = DateTime(2025, 9, 13);
  int rangeDays = 8;
  String status = 'All';

  DateTime get rangeEnd => rangeStart.add(Duration(days: rangeDays - 1));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          if (widget.showTopBar) _fakeTopBar(),
          _Toolbar(
            title: '$rangeDays days   ${_fmt(rangeStart)} – ${_fmt(rangeEnd)}',
            status: status,
            onPrev: () =>
                setState(() => rangeStart = rangeStart.subtract(const Duration(days: 7))),
            onNext: () =>
                setState(() => rangeStart = rangeStart.add(const Duration(days: 7))),
            onToday: () {
              final now = DateTime.now();
              setState(() => rangeStart = DateTime(now.year, now.month, now.day));
            },
            onStatusChanged: (v) => setState(() => status = v),
            onExportPdf: () {},
            onExportExcel: () {},
          ),
          const Divider(height: 1),

          // Tam ekrana sığan özel grid
          Expanded(
            child: LayoutBuilder(
              builder: (ctx, c) {
                // MIN sütun genişlikleri (px) – CAM limits: TAH, TAC, Date
                final mins = <double>[
                  90,  // 0 Title
                  80,  // 1 Start
                  80,  // 2 End
                  90,  // 3 Aircraft Reg
                  70,  // 4 Aircraft TAH
                  70,  // 5 Aircraft TAC
                  80,  // 6 CAM TAH
                  80,  // 7 CAM TAC
                  90,  // 8 CAM Date
                  90,  // 9 Estimated TAH
                  90,  // 10 Estimated TAC
                  60,  // 11 Files
                  120, // 12 Notes
                  80,  // 13 Status
                  110, // 14 Work order
                  80,  // 15 Tags
                  70,  // 16 Action
                ];
                final totalMin = mins.fold<double>(0, (s, e) => s + e);
                final w = c.maxWidth;
                final scale = w / totalMin; // tabloyu ekrana oransal sığdır
                final cols = mins.map((e) => e * scale).toList();

                double sum(int from, int to) =>
                    cols.sublist(from, to).fold(0, (s, e) => s + e);

                final aircraftW = sum(3, 6); // 3..5
                final camW = sum(6, 9);      // 6..8  (TAH, TAC, Date)
                final estW = sum(9, 11);     // 9..10 (TAH, TAC)

                const h1 = 28.0; // grup başlığı
                const h2 = 28.0; // kolon başlığı
                final border = Border.all(color: const Color(0xFFE0E6EF));

                // Grup başlık satırı
                final groupHeader = Row(
                  children: [
                    _cell(width: cols[0], height: h1, border: border),
                    _cell(width: cols[1], height: h1, border: border),
                    _cell(width: cols[2], height: h1, border: border),
                    _cell(
                      width: aircraftW,
                      height: h1,
                      border: border,
                      child: const Center(
                        child: Text('Aircraft',
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                      ),
                    ),
                    _cell(
                      width: camW,
                      height: h1,
                      border: border,
                      child: const Center(
                        child: Text('CAM limits',
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                      ),
                    ),
                    _cell(
                      width: estW,
                      height: h1,
                      border: border,
                      child: const Center(
                        child: Text('Estimated',
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                      ),
                    ),
                    _cell(width: cols[11], height: h1, border: border),
                    _cell(width: cols[12], height: h1, border: border),
                    _cell(width: cols[13], height: h1, border: border),
                    _cell(width: cols[14], height: h1, border: border),
                    _cell(width: cols[15], height: h1, border: border),
                    _cell(width: cols[16], height: h1, border: border),
                  ],
                );

                // Kolon başlık satırı (CAM: TAH, TAC, Date)
                final header = Row(
                  children: [
                    _head('Title', cols[0], h2, border),
                    _head('Start', cols[1], h2, border),
                    _head('End', cols[2], h2, border),

                    _head('Reg', cols[3], h2, border),
                    _head('TAH', cols[4], h2, border),
                    _head('TAC', cols[5], h2, border),

                    _head('TAH', cols[6], h2, border),  // CAM
                    _head('TAC', cols[7], h2, border),
                    _head('Date', cols[8], h2, border),

                    _head('TAH', cols[9], h2, border),  // Estimated
                    _head('TAC', cols[10], h2, border),

                    _head('Files', cols[11], h2, border),
                    _head('Notes', cols[12], h2, border),
                    _head('Status', cols[13], h2, border),
                    _head('Work order', cols[14], h2, border),
                    _head('Tags', cols[15], h2, border),
                    _head('Action', cols[16], h2, border),
                  ],
                );

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    groupHeader,
                    header,
                    const Divider(height: 0),
                    Expanded(child: Container(color: Colors.white)), // şimdilik veri yok
                  ],
                );
              },
            ),
          ),

          // Alt yeşil buton
          Container(
            padding: const EdgeInsets.all(10),
            alignment: Alignment.centerLeft,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFF2BB673),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onPressed: () {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => const AddMaintenanceDialog(),
                            );
                          },
              child: const Text('ADD MAINTENANCE'),
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(DateTime d) {
    const m = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${d.day} ${m[d.month - 1]}, ${d.year}';
  }

  Widget _fakeTopBar() => Container(
        height: 50,
        color: const Color(0xFF1E6BA8),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: const Text(
          'MX ▸ Scheduled Maintenance',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      );

  // ---- küçük yardımcılar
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

/* --------------------------- Toolbar (üst şerit) --------------------------- */

class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.title,
    required this.status,
    required this.onPrev,
    required this.onNext,
    required this.onToday,
    required this.onStatusChanged,
    required this.onExportPdf,
    required this.onExportExcel,
  });

  final String title;
  final String status;
  final VoidCallback onPrev, onNext, onToday, onExportPdf, onExportExcel;
  final ValueChanged<String> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFFF4F8FF),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(width: 12),
          _iconBtn(Icons.chevron_left, onPrev),
          _iconBtn(Icons.chevron_right, onNext),
          const SizedBox(width: 6),
          TextButton.icon(
            onPressed: onToday,
            icon: const Icon(Icons.today, size: 18),
            label: const Text('TODAY'),
            style: _tbStyle(),
          ),
          const SizedBox(width: 16),
          const Text('Status  '),
          SizedBox(
            height: 32,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: status,
                isDense: true,
                onChanged: (v) => v != null ? onStatusChanged(v) : null,
                items: const ['All', 'Open', 'Closed', 'Planned']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
              ),
            ),
          ),
          const SizedBox(width: 16),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.airplanemode_active, size: 18),
            label: const Text('AIRCRAFT'),
            style: _tbStyle(),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.filter_list, size: 18),
            label: const Text('FILTER'),
            style: _tbStyle(),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: onExportPdf,
            icon: const Icon(Icons.picture_as_pdf, size: 18),
            label: const Text('Export PDF'),
            style: _tbStyle(),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: onExportExcel,
            icon: const Icon(Icons.grid_on, size: 18),
            label: const Text('Export Excel'),
            style: _tbStyle(),
          ),
          const SizedBox(width: 6),
          IconButton(onPressed: () {}, icon: const Icon(Icons.close)),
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

  Widget _iconBtn(IconData i, VoidCallback onTap) =>
      IconButton(onPressed: onTap, icon: Icon(i));
}
