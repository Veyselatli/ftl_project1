import 'package:flutter/material.dart';
import '../../widgets/app_topbar.dart';
import 'new_trip/new_trip_sheet.dart';
import 'new_positioning_sheet.dart';

class OpsTablePage extends StatefulWidget {
  const OpsTablePage({super.key, this.showTopBar = true});
  final bool showTopBar;

  @override
  State<OpsTablePage> createState() => _OpsTablePageState();
}

class _OpsTablePageState extends State<OpsTablePage> {
  // Başlangıç tarihi (ekrandaki gibi örnek)
  DateTime start = DateTime(2025, 9, 13);
  final int dayCount = 12;

  // Scroll senkronu
  final ScrollController _leftV = ScrollController();
  final ScrollController _rightV = ScrollController();
  final ScrollController _headH = ScrollController();
  final ScrollController _gridH = ScrollController();

  // Kuyruk veri seti
  final List<_TailRow> tails = const [
    _TailRow(title: 'Not Assigned', type: ''),
    _TailRow(title: 'T7-EWET', type: 'E55P'),
    _TailRow(title: 'TC-ACA', type: 'H25B'),
    _TailRow(title: 'TC-ARC', type: 'GL5T'),
    _TailRow(title: 'TC-ARD', type: 'H25B'),
  ];

  // Layout
  static const double _topBarH = 50;
  static const double _subBarH = 44;
  static const double _headerH = 36;
  static const double _rowH = 180;
  static const double _leftW = 180;
  static const double _colW = 220;

  @override
  void initState() {
    super.initState();
    _leftV.addListener(() {
      if (_rightV.hasClients && _rightV.offset != _leftV.offset) {
        _rightV.jumpTo(_leftV.offset);
      }
    });
    _rightV.addListener(() {
      if (_leftV.hasClients && _leftV.offset != _rightV.offset) {
        _leftV.jumpTo(_rightV.offset);
      }
    });
    _headH.addListener(() {
      if (_gridH.hasClients && _gridH.offset != _headH.offset) {
        _gridH.jumpTo(_headH.offset);
      }
    });
    _gridH.addListener(() {
      if (_headH.hasClients && _headH.offset != _gridH.offset) {
        _headH.jumpTo(_gridH.offset);
      }
    });
  }

  @override
  void dispose() {
    _leftV.dispose();
    _rightV.dispose();
    _headH.dispose();
    _gridH.dispose();
    super.dispose();
  }

  List<DateTime> get _days =>
      List.generate(dayCount, (i) => start.add(Duration(days: i)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          if (widget.showTopBar) const AppTopBar(height: _topBarH),

          // ==== ÜST ŞERİT (TABLE / CALENDAR / TIMELINE + kontroller) ====
          _SubToolbar(
            height: _subBarH,
            centerDate: start,
            onPrev: () => setState(() => start = start.subtract(const Duration(days: 1))),
            onNext: () => setState(() => start = start.add(const Duration(days: 1))),
            onToday: () {
              final now = DateTime.now().toUtc();
              setState(() => start = DateTime(now.year, now.month, now.day));
            },
          ),

          // ==== TARİH BAŞLIĞI (yatay scroll) ====
          Container(
            height: _headerH,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey.shade300),
                bottom: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: _leftW,
                  child: const _HeaderLeft(),
                ),
                Expanded(
                  child: Scrollbar(
                    controller: _headH,
                    thumbVisibility: true,
                    child: ListView.builder(
                      controller: _headH,
                      scrollDirection: Axis.horizontal,
                      itemCount: _days.length,
                      itemBuilder: (_, i) {
                        final d = _days[i];
                        final label =
                            '${d.day} ${_month3(d)} ${_weekday3(d)}';
                        final weekend = d.weekday == DateTime.saturday ||
                            d.weekday == DateTime.sunday;
                        return Container(
                          alignment: Alignment.center,
                          width: _colW,
                          color: weekend
                              ? const Color(0xFFFFE8E8)
                              : Colors.white,
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==== GÖVDE (sol kuyruk listesi + sağ hücre ızgarası) ====
          Expanded(
            child: Row(
              children: [
                // SOL
                SizedBox(
                  width: _leftW,
                  child: Scrollbar(
                    controller: _leftV,
                    thumbVisibility: true,
                    child: ListView.builder(
                      controller: _leftV,
                      itemExtent: _rowH,
                      itemCount: tails.length,
                      itemBuilder: (_, i) => _LeftCell(row: tails[i]),
                    ),
                  ),
                ),
                // SAĞ GRID
                Expanded(
                  child: Scrollbar(
                    controller: _rightV,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: _rightV,
                      child: SizedBox(
                        height: _rowH * tails.length,
                        child: Scrollbar(
                          controller: _gridH,
                          notificationPredicate: (notif) =>
                              notif.metrics.axis == Axis.horizontal,
                          thumbVisibility: true,
                          child: ListView.builder(
                            controller: _gridH,
                            scrollDirection: Axis.horizontal,
                            itemCount: _days.length,
                            itemBuilder: (_, c) {
                              final d = _days[c];
                              final weekend = d.weekday == DateTime.saturday ||
                                  d.weekday == DateTime.sunday;
                              return Column(
                                children: List.generate(tails.length, (r) {
                                  final text = (r == 0)
                                      ? ''
                                      : (r % 2 == 0 ? 'LTAC' : 'LTBA');
                                  return Container(
                                    width: _colW,
                                    height: _rowH,
                                    decoration: BoxDecoration(
                                      color: weekend
                                          ? const Color(0xFFFFF4F4)
                                          : Colors.white,
                                      border: Border(
                                        right: BorderSide(
                                            color: Colors.grey.shade300),
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      text,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black54),
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==== ALT BUTONLAR ====
          Container(
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                _green('NEW TRIP', onTap: () {showNewTripSheet(context);}),
                const SizedBox(width: 6),
                _green('NEW RESERVATION', onTap: () {showNewPositioningSheet(context);}),
                const SizedBox(width: 6),
                _green('NEW MAINTENANCE', onTap: () {}),
                const SizedBox(width: 6),
                _green('NEW SIMULATOR', onTap: () {}),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('SERVICE REQUESTS'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _month3(DateTime d) =>
      ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sept','Oct','Nov','Dec'][d.month-1];
  static String _weekday3(DateTime d) =>
      ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][d.weekday-1];

  static Widget _green(String label, {required VoidCallback onTap}) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF7CC043),
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 36),
        padding: const EdgeInsets.symmetric(horizontal: 14),
      ),
      child: Text(label),
    );
  }
}

/* ----------------- Parçalar ----------------- */

class _HeaderLeft extends StatelessWidget {
  const _HeaderLeft();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: const Text(
        '',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _LeftCell extends StatelessWidget {
  const _LeftCell({required this.row});
  final _TailRow row;

  @override
  Widget build(BuildContext context) {
    final bool isGroup = row.type.isEmpty; // Not Assigned
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: isGroup ? Colors.white : Colors.white,
        border: Border(
          right: BorderSide(color: Colors.grey.shade300),
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (!isGroup)
            Text(
              row.type,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (!isGroup) const SizedBox(width: 6),
          Expanded(
            child: Text(
              row.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: isGroup ? 13 : 12,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TailRow {
  final String title;
  final String type; // E55P, H25B...
  const _TailRow({required this.title, required this.type});
}

/* ----------------- Üst kısa toolbar ----------------- */

class _SubToolbar extends StatelessWidget {
  const _SubToolbar({
    required this.height,
    required this.centerDate,
    required this.onPrev,
    required this.onNext,
    required this.onToday,
  });

  final double height;
  final DateTime centerDate;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onToday;

  @override
  Widget build(BuildContext context) {
    final dateLabel =
        '${centerDate.day} ${_month3(centerDate)} ${centerDate.year}';

    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FB),
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          // Sol: toggle’lar
          _chip(Icons.table_chart, 'TABLE', selected: true, onTap: () {}),
          const SizedBox(width: 8),
          _chip(Icons.calendar_month, 'CALENDAR', onTap: () {}),
          const SizedBox(width: 8),
          _chip(Icons.timeline, 'TIMELINE', onTap: () {}),
          const SizedBox(width: 12),

          // Orta: tarih kontrol
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Text(dateLabel, style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 8),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: onPrev,
                  icon: const Icon(Icons.arrow_back, size: 18),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: onNext,
                  icon: const Icon(Icons.arrow_forward, size: 18),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(onPressed: onToday, child: const Text('TODAY')),
          const SizedBox(width: 8),

          // UTC açılır
          SizedBox(
            height: 32,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: 'UTC',
                items: const [
                  DropdownMenuItem(value: 'UTC', child: Text('UTC')),
                ],
                onChanged: (_) {},
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Sağ araçlar
          OutlinedButton(
            onPressed: () {},
            child: Row(
              children: const [
                Icon(Icons.flight, size: 16),
                SizedBox(width: 6),
                Text('AIRCRAFT'),
              ],
            ),
          ),
          const SizedBox(width: 6),
          OutlinedButton(
            onPressed: () {},
            child: Row(
              children: const [
                Icon(Icons.filter_list, size: 16),
                SizedBox(width: 6),
                Text('FILTER'),
                SizedBox(width: 6),
                _Badge('0'),
              ],
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  static Widget _chip(IconData icon, String label,
      {bool selected = false, required VoidCallback onTap}) {
    final bg = selected ? const Color(0xFF2BB673) : Colors.white;
    final fg = selected ? Colors.white : Colors.black87;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: fg, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  static String _month3(DateTime d) =>
      ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sept','Oct','Nov','Dec'][d.month-1];
}

class _Badge extends StatelessWidget {
  const _Badge(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: const TextStyle(fontSize: 11)),
    );
  }
}
