import 'package:flutter/material.dart';
import '../widgets/app_topbar.dart';

class FleetPlanningPage extends StatefulWidget {
  const FleetPlanningPage({super.key, this.showTopBar = true});

  /// AppShell içinde kullanırken `showTopBar: false` geçiyoruz.
  final bool showTopBar;

  @override
  State<FleetPlanningPage> createState() => _FleetPlanningPageState();
}

class _FleetPlanningPageState extends State<FleetPlanningPage> {
  // Üst şeritteki aralık etiketi (şimdilik statik)
  String rangeLabel = 'Today, next 30 days';

  // Başlıktaki kuyruk seçimleri
  final List<String> tails = const ['?', 'T7-EWET', 'TC-ACA', 'TC-ARC', 'TC-ARD', 'TC-FRK'];
  String selectedTail = '?';

  static const double _topBarH = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          if (widget.showTopBar) const AppTopBar(height: _topBarH),

          // ===== ÜST ARAÇ ÇUBUĞU =====
          _TopToolbar(
            rangeLabel: rangeLabel,
            onToday: () {}, // TODO: tarihe atla
            onPrev: () {},  // TODO: önceki aralığa git
            onNext: () {},  // TODO: sonraki aralığa git
            onAircraft: () {}, // TODO: filtre paneli
            onFilter: () {},   // TODO: genel filtre
          ),

          // ===== TABLO BAŞLIĞI =====
          _HeaderRow(
            tails: tails,
            selectedTail: selectedTail,
            onTailChanged: (v) => setState(() => selectedTail = v),
          ),

          // ===== GÖVDE (boş durum) =====
          const _EmptyState(),

          // ===== ALT BUTONLAR =====
          _BottomBar(
            onSave: () {}, // TODO: kaydet akışı
            onCancel: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
    );
  }
}

/* ==================== Widgets ==================== */

class _TopToolbar extends StatelessWidget {
  const _TopToolbar({
    required this.rangeLabel,
    required this.onToday,
    required this.onPrev,
    required this.onNext,
    required this.onAircraft,
    required this.onFilter,
  });

  final String rangeLabel;
  final VoidCallback onToday;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onAircraft;
  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FB),
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Text('31 days', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(width: 12),
          Text(rangeLabel),
          const SizedBox(width: 16),

          _iconBtn(Icons.arrow_back, onPrev),
          const SizedBox(width: 6),
          _iconBtn(Icons.arrow_forward, onNext),
          const SizedBox(width: 12),

          OutlinedButton(onPressed: onToday, child: const Text('TODAY')),
          const SizedBox(width: 12),

          const Icon(Icons.flight, size: 18, color: Colors.black54),
          const SizedBox(width: 6),
          OutlinedButton(onPressed: onAircraft, child: const Text('AIRCRAFT')),
          const SizedBox(width: 8),

          OutlinedButton(onPressed: onFilter, child: const Text('FILTER')),
          const Spacer(),
        ],
      ),
    );
  }

  static Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(minimumSize: const Size(36, 36), padding: EdgeInsets.zero),
      child: Icon(icon, size: 18),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({
    required this.tails,
    required this.selectedTail,
    required this.onTailChanged,
  });

  final List<String> tails;
  final String selectedTail;
  final ValueChanged<String> onTailChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          _th('Date', flex: 2),
          _th('BLOFF'),
          _th('Route', flex: 2),
          _th('BLON'),
          _th('BLK'),
          _th('Legs'),

          // Sağda: kuyruk seçimleri
          Expanded(
            flex: 6,
            child: Row(
              children: [
                const SizedBox(width: 4),
                ...tails.map((t) => Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Radio<String>(
                            value: t,
                            groupValue: selectedTail,
                            onChanged: (v) => onTailChanged(v!),
                            visualDensity: VisualDensity.compact,
                          ),
                          Text(t, style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _th(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_outline, size: 64, color: Colors.black.withValues(alpha: 0.25)),
            const SizedBox(height: 8),
            const Text('No data matching filter criteria'),
          ],
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.onSave, required this.onCancel});

  final VoidCallback onSave;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          OutlinedButton(onPressed: onSave, child: const Text('SAVE')),
          const SizedBox(width: 8),
          OutlinedButton(onPressed: onCancel, child: const Text('CANCEL')),
          const Spacer(),
        ],
      ),
    );
  }
}
