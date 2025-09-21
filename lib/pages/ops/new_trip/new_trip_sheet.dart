import 'package:flutter/material.dart';

import 'widgets/top_strip.dart';
import 'widgets/row_editor.dart';
import 'widgets/bottom_actions.dart';
import 'widgets/rail_panel.dart';

/// NEW TRIP – alt düzenleyici + sağ panel.
/// Kullanım: `showNewTripSheet(context);`
Future<void> showNewTripSheet(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(.25),
    builder: (ctx) {
      final h = MediaQuery.of(ctx).size.height * .95; // neredeyse tam ekran
      return _NewTripSheet(height: h);
    },
  );
}

class _NewTripSheet extends StatefulWidget {
  const _NewTripSheet({required this.height});
  final double height;

  @override
  State<_NewTripSheet> createState() => _NewTripSheetState();
}

class _NewTripSheetState extends State<_NewTripSheet> {
  /// Sağ panelde seçili sekme (ACFT varsayılan)
  int railIndex = 8;

  // ===== TRIP form state =====
  final tripNo = TextEditingController();
  String status = 'Confirmed';
  String type = 'PAX Charter';
  bool isCommercial = false;
  final client = TextEditingController();
  final assignee = TextEditingController();
  String marketplace = '--';
  final mvtTo = TextEditingController();
  final tag = TextEditingController();
  final notes = TextEditingController();
  final supInfo = TextEditingController();

  @override
  void dispose() {
    tripNo.dispose();
    client.dispose();
    assignee.dispose();
    mvtTo.dispose();
    tag.dispose();
    notes.dispose();
    supInfo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Material(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          child: Row(
            children: [
              // ==== SOL ALAN: üst chip bar + satır düzenleyici + alt butonlar ====
              Expanded(
                child: Column(
                  children: [
                    TopStrip(onClose: () => Navigator.of(context).maybePop()),
                    const RowEditor(),               // tek satırlık mock grid
                    const Divider(height: 1),
                    const Expanded(child: SizedBox()),
                    BottomActions(
                      onSave: () {
                        // TODO: kaydet
                        Navigator.of(context).pop();
                      },
                      onCancel: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),

              // ==== SAĞ ALAN: NavigationRail + sekme içerikleri ====
              SizedBox(
                width: 420,
                child: RightRailPanel(
                  railIndex: railIndex,
                  onIndexChanged: (i) => setState(() => railIndex = i),

                  // TRIP form binding’leri
                  tripNo: tripNo,
                  status: status,
                  onStatus: (v) => setState(() => status = v),
                  type: type,
                  onType: (v) => setState(() => type = v),
                  isCommercial: isCommercial,
                  onCommercial: (v) => setState(() => isCommercial = v),
                  client: client,
                  assignee: assignee,
                  marketplace: marketplace,
                  onMarketplace: (v) => setState(() => marketplace = v),
                  mvtTo: mvtTo,
                  tag: tag,
                  notes: notes,
                  supInfo: supInfo,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
