// lib/app/app_shell.dart
import 'package:flutter/material.dart';

import '../widgets/app_topbar.dart';
import '../pages/schedule_page.dart';
import '../pages/fleet_planning_page.dart';
import '../pages/settings_admin_page.dart';
import '../constants/nav_indices.dart';
import '../pages/ops/ops_table_page.dart';
import '../pages/mx/mx_fleet_page.dart';
import '../pages/mx/mx_fleet_documents_page.dart';
import '../pages/mx/mx_scheduled_maintenance_page.dart';
import '../pages/mx/mx_hold_item_list_page.dart';
import '../pages/reports/reports_wizard_page.dart';
import '../pages/reports/crew/block_time_by_function_page.dart';


class AppShell extends StatefulWidget {
  const AppShell({super.key});

  /// Üst bardan erişim için kısayol
  static _AppShellState of(BuildContext context) =>
      context.findAncestorStateOfType<_AppShellState>()!;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const double topBarH = 50;

  /// Gösterilecek sayfanın indeksi
  int index = pageSched;

  /// Tüm sayfalar burada tutulur. `go()` çağrılarında dinamik olarak genişler.
  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();

    // Bu projede kesin kullanacağımız sayfa indeksleri
    final mustHave = <int>[
      pageSched,
      pageFleetPlanning,
      pageSettingsAdmin,
      pageOpsTable,     // ✅ eklendi
      pageMxFleet,      // ✅ eklendi
      pageMxFleetDocuments, // ✅ eklendi
      pageMxScheduledMaintenance, // ✅ eklendi
      pageMxHoldItemList, // ✅ eklendi
      pageReportsWizard, // ✅ eklendi
    ];

    // Kapasiteyi garanti et (en büyük indeks kadar placeholder hazırla)
    _ensureCapacity(mustHave.reduce((a, b) => a > b ? a : b));

    // Bilinen sayfaları yerleştir
    _pages[pageSched]         = const SchedulePage(showTopBar: false);
    _pages[pageFleetPlanning] = const FleetPlanningPage(showTopBar: false);
    _pages[pageSettingsAdmin] = const SettingsAdminPage();
    _pages[pageOpsTable]      = const OpsTablePage(showTopBar: false);
    _pages[pageMxFleet]       = const MxFleetPage(showTopBar: false); // ✅ MX ▸ Fleet
    _pages[pageMxFleetDocuments]  = const MxFleetDocumentsPage(showTopBar: false); // ✅
    _pages[pageMxScheduledMaintenance] = const MxScheduledMaintenancePage(showTopBar: false); // ✅
    _pages[pageMxHoldItemList] = const MxHoldItemListPage(showTopBar: false); // ✅
    _pages[pageReportsWizard] = const ReportsWizardPage(showTopBar: false); // ✅
  }

  /// Belirli bir indekse git. Gerekirse placeholder sayfalar ekler.
  void go(int i) {
    _ensureCapacity(i);
    // Lazy inject pages that may not be pre-wired in initState
    if (i == pageReportsWizard) {
      _pages[i] = const ReportsWizardPage(showTopBar: false);
    } else if (i == pageReportsCrewBlockTimeByFunction) {
      _pages[i] = const BlockTimeByFunctionPage(showTopBar: false);
    }
    setState(() => index = i);
  }

  /// Dışarıdaki menüler `AppShell.of(context).go(...)` çağırdığında
  /// liste yeterince uzun değilse genişletir ve boş alanları yer tutucu ile doldurur.
  void _ensureCapacity(int targetIndex) {
    while (_pages.length <= targetIndex) {
      _pages.add(const _ComingSoonPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppTopBar(height: topBarH), // ✅ her sayfada sabit
          Expanded(
            child: IndexedStack(
              index: index,
              children: _pages.isEmpty
                  ? const [_ComingSoonPage()]
                  : _pages,
            ),
          ),
        ],
      ),
    );
  }
}

/* ---------- Basit yer tutucu sayfa ---------- */
class _ComingSoonPage extends StatelessWidget {
  const _ComingSoonPage();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF4F7FB),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.info_outline, size: 64, color: Colors.black54),
          SizedBox(height: 8),
          Text('Coming soon / Placeholder',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
