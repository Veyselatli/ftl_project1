import 'package:flutter/material.dart';

// Üst bar
import '../widgets/app_topbar.dart';

// Parçalanmış UI bileşenleri
import '../widgets/tools_toolbar.dart';
import '../widgets/aircraft_left_cell.dart';
import '../widgets/schedule_header.dart';
import '../widgets/schedule_grid.dart';

// Dialoglar
import '../widgets/new_schedule_dialog.dart';
import '../widgets/select_flights_dialog.dart';

// Modeller
import '../models/aircraft_row.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key, this.showTopBar = true});

  /// AppShell içinde kullanırken `showTopBar: false` geçiyoruz.
  final bool showTopBar;

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  // Scroll controller’lar (sol/dik, sağ/dik, üst/yat, grid/yat)
  final ScrollController _leftV = ScrollController();
  final ScrollController _rightV = ScrollController();
  final ScrollController _topH = ScrollController();
  final ScrollController _gridH = ScrollController();

  // Örnek gün başlıkları
  final List<String> _days = const [
    '10 Sep (Wed)',
    '11 Sep (Thu)',
    '12 Sep (Fri)',
    '13 Sep (Sat)',
    '14 Sep (Sun)',
    '15 Sep (Mon)',
    '16 Sep (Tue)',
  ];

  // Sol panel satırları (örnek)
  final List<AircraftRow> _rows = const [
    AircraftRow(groupTitle: 'T7-EWET', reg: 'E55P', type: 'E55P'),
    AircraftRow(groupTitle: 'TC-ACA', reg: 'H800XP', type: 'H800XP'),
    AircraftRow(groupTitle: 'TC-ARC', reg: 'GL5T1', type: 'GL5T1'),
    AircraftRow(groupTitle: 'TC-ARD', reg: 'H800XP', type: 'H800XP'),
    AircraftRow(groupTitle: 'TC-FRK', reg: 'GLEX1', type: 'GLEX1'),
  ];

  // Layout sabitleri
  static const double _topBarH = 50;
  static const double _headerH = 72;
  static const double _rowH = 120;
  static const double _leftPaneW = 170;
  static const double _colW = 260;

  @override
  void initState() {
    super.initState();
    // Dikey scroll senkronizasyonu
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
    // Yatay scroll senkronizasyonu
    _topH.addListener(() {
      if (_gridH.hasClients && _gridH.offset != _topH.offset) {
        _gridH.jumpTo(_topH.offset);
      }
    });
    _gridH.addListener(() {
      if (_topH.hasClients && _topH.offset != _gridH.offset) {
        _topH.jumpTo(_gridH.offset);
      }
    });
  }

  @override
  void dispose() {
    _leftV.dispose();
    _rightV.dispose();
    _topH.dispose();
    _gridH.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          if (widget.showTopBar) const AppTopBar(height: _topBarH),

          // Üst araç çubuğu (FROM/TO, Search, vs.)
          const ToolsToolbar(height: 54),

          // Başlık + Gövde
          Expanded(
            child: Column(
              children: [
                // Tarih başlıkları (yatay scroll) + sol boşluk alanı
                ScheduleHeader(
                  days: _days,
                  headerHeight: _headerH,
                  leftPaneWidth: _leftPaneW,
                  colWidth: _colW,
                  topH: _topH,
                ),

                // Gövde: Sol uçak/reg listesi + sağ grid
                Expanded(
                  child: Row(
                    children: [
                      // SOL PANEL
                      SizedBox(
                        width: _leftPaneW,
                        child: Scrollbar(
                          controller: _leftV,
                          thumbVisibility: true,
                          child: ListView.builder(
                            controller: _leftV,
                            itemExtent: _rowH,
                            itemCount: _rows.length,
                            itemBuilder: (context, i) => AircraftLeftCell(
                              row: _rows[i],
                              showDivider: i != _rows.length - 1,
                            ),
                          ),
                        ),
                      ),

                      // SAĞ GRID (yatay + dikey)
                      Expanded(
                        child: ScheduleGrid(
                          days: _days,
                          rowCount: _rows.length,
                          rowHeight: _rowH,
                          colWidth: _colW,
                          rightV: _rightV,
                          gridH: _gridH,
                        ),
                      ),
                    ],
                  ),
                ),

                // ALT BUTON BAR
                Container(
                  height: 56,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Row(
                    children: [
                      // NEW SCHEDULE
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => const NewScheduleDialog(),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7CC043),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 36),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        ),
                        child: const Text('NEW SCHEDULE'),
                      ),
                      const SizedBox(width: 8),

                      // SELECT FLIGHTS
                      OutlinedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => const SelectFlightsDialog(),
                          );
                        },
                        child: const Text('SELECT FLIGHTS'),
                      ),
                      const SizedBox(width: 8),

                      // Diğer butonlar (şimdilik maket)
                      OutlinedButton(onPressed: null, child: const Text('MODIFY FLIGHTS')),
                      const SizedBox(width: 8),
                      OutlinedButton(onPressed: () {}, child: const Text('EXPORT')),
                      const SizedBox(width: 8),
                      OutlinedButton(onPressed: () {}, child: const Text('DELETE')),
                      const Spacer(),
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
