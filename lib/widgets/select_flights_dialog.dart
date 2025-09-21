import 'package:flutter/material.dart';

class SelectFlightsDialog extends StatefulWidget {
  const SelectFlightsDialog({super.key});

  @override
  State<SelectFlightsDialog> createState() => _SelectFlightsDialogState();
}

class _SelectFlightsDialogState extends State<SelectFlightsDialog> {
  // ----- Form State -----
  String version = 'Main';
  DateTime? fromDate;
  DateTime? toDate;

  final Map<String, bool> days = {
    'Mon': true,
    'Tue': true,
    'Wed': true,
    'Thu': true,
    'Fri': true,
    'Sat': true,
    'Sun': true,
  };

  String published = 'All';
  bool notAssigned = true;

  // Aircraft filter + selectable chips
  final TextEditingController aircraftSearchCtrl = TextEditingController();
  final List<String> aircraftChips = ['T7-EWET', 'TC-ACA', 'TC-ARC', 'TC-ARD', 'TC-FRK'];
  final Set<String> selectedAircraft = {}; // chip selection

  // Other filters
  String flightNoFilter = 'All';
  final TextEditingController adepCtrl = TextEditingController();
  final TextEditingController adesCtrl = TextEditingController();
  final TextEditingController tagsCtrl = TextEditingController();

  // Results (mock)
  final List<_FlightRow> allResults = []; // şimdilik boş
  final Set<String> selectedIds = {};     // seçilen uçuş id’leri

  @override
  void dispose() {
    aircraftSearchCtrl.dispose();
    adepCtrl.dispose();
    adesCtrl.dispose();
    tagsCtrl.dispose();
    super.dispose();
  }

  // ----- Helpers -----
  Future<void> _pickDate({required bool isFrom}) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 3),
      initialDate: isFrom ? (fromDate ?? now) : (toDate ?? (fromDate ?? now)),
    );
    if (picked != null) {
      setState(() {
        if (isFrom) {
          fromDate = picked;
          if (toDate != null && toDate!.isBefore(fromDate!)) {
            toDate = fromDate;
          }
        } else {
          toDate = picked;
          if (fromDate != null && toDate!.isBefore(fromDate!)) {
            fromDate = toDate;
          }
        }
      });
    }
  }

  String _fmt(DateTime? dt) {
    if (dt == null) return '';
    return '${dt.day.toString().padLeft(2, '0')} '
        '${_month(dt.month)} ${dt.year}';
  }

  String _month(int m) {
    const map = {
      1: 'Jan', 2: 'Feb', 3: 'Mar', 4: 'Apr', 5: 'May', 6: 'Jun',
      7: 'Jul', 8: 'Aug', 9: 'Sep', 10: 'Oct', 11: 'Nov', 12: 'Dec'
    };
    return map[m]!;
  }

  void _selectDays(bool value) {
    for (final k in days.keys) {
      days[k] = value;
    }
    setState(() {});
  }

  void _clearAllResults() {
    selectedIds.clear();
    setState(() {});
  }

  void _selectAllResults() {
    selectedIds
      ..clear()
      ..addAll(allResults.map((e) => e.id));
    setState(() {});
  }

  // ----- UI -----
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200, maxHeight: 700),
        child: Column(
          children: [
            // Header
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Row(
                children: [
                  const Text(
                    'Select flights',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, size: 18),
                    tooltip: 'Close',
                  ),
                ],
              ),
            ),

            // Body: Left filters + Right results
            Expanded(
              child: Row(
                children: [
                  // LEFT FILTERS
                  SizedBox(
                    width: 520,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _section([
                            _Labeled(
                              'Version',
                              DropdownButtonFormField<String>(
                                value: version,
                                items: const ['Main', 'Summer-2025', 'Draft-1']
                                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                    .toList(),
                                onChanged: (v) => setState(() => version = v ?? version),
                                decoration: _inputDeco(),
                                isDense: true,
                              ),
                            ),
                          ]),

                          _divider(),

                          _section([
                            Row(
                              children: [
                                Expanded(
                                  child: _Labeled(
                                    'From',
                                    TextField(
                                      controller: TextEditingController(text: _fmt(fromDate)),
                                      readOnly: true,
                                      decoration: _inputDeco(
                                        suffix: InkWell(
                                          onTap: () => _pickDate(isFrom: true),
                                          child: const Icon(Icons.calendar_today, size: 16),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: _Labeled(
                                    'To',
                                    TextField(
                                      controller: TextEditingController(text: _fmt(toDate)),
                                      readOnly: true,
                                      decoration: _inputDeco(
                                        suffix: InkWell(
                                          onTap: () => _pickDate(isFrom: false),
                                          child: const Icon(Icons.calendar_today, size: 16),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _Labeled(
                              'Days',
                              Wrap(
                                spacing: 12,
                                runSpacing: 4,
                                children: days.keys.map((k) {
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Checkbox(
                                        value: days[k],
                                        onChanged: (v) => setState(() => days[k] = v ?? false),
                                        visualDensity: VisualDensity.compact,
                                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      Text(k, style: const TextStyle(fontSize: 12)),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 2, bottom: 4),
                              child: Row(
                                children: [
                                  TextButton(
                                    onPressed: () => _selectDays(true),
                                    child: const Text('Select All', style: TextStyle(fontSize: 12)),
                                  ),
                                  const SizedBox(width: 4),
                                  TextButton(
                                    onPressed: () => _selectDays(false),
                                    child: const Text('Select None', style: TextStyle(fontSize: 12)),
                                  ),
                                ],
                              ),
                            ),
                          ]),

                          _divider(),

                          _section([
                            _Labeled(
                              'Published',
                              DropdownButtonFormField<String>(
                                value: published,
                                items: const ['All', 'Published', 'Draft']
                                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                    .toList(),
                                onChanged: (v) => setState(() => published = v ?? published),
                                isDense: true,
                                decoration: _inputDeco(),
                              ),
                            ),
                          ]),

                          _divider(),

                          _section([
                            Row(
                              children: [
                                Checkbox(
                                  value: notAssigned,
                                  onChanged: (v) => setState(() => notAssigned = v ?? false),
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                const Text('Not assigned', style: TextStyle(fontSize: 12)),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _Labeled(
                              'Aircraft',
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextField(
                                    controller: aircraftSearchCtrl,
                                    decoration: _inputDeco(),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: aircraftChips.map((tail) {
                                      final selected = selectedAircraft.contains(tail);
                                      return FilterChip(
                                        label: Text(tail),
                                        selected: selected,
                                        onSelected: (v) {
                                          setState(() {
                                            if (v) {
                                              selectedAircraft.add(tail);
                                            } else {
                                              selectedAircraft.remove(tail);
                                            }
                                          });
                                        },
                                        selectedColor:
                                            const Color(0xFF1E6BA8).withValues(alpha: 0.12),
                                        visualDensity: VisualDensity.compact,
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ]),

                          _divider(),

                          _section([
                            _Labeled(
                              'Flight No.',
                              DropdownButtonFormField<String>(
                                value: flightNoFilter,
                                items: const ['All', 'AYJ-001', 'AYJ-002']
                                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                    .toList(),
                                onChanged: (v) => setState(() => flightNoFilter = v ?? flightNoFilter),
                                isDense: true,
                                decoration: _inputDeco(),
                              ),
                            ),
                          ]),

                          _divider(),

                          _section([
                            Row(
                              children: [
                                Expanded(
                                  child: _Labeled('ADEP', TextField(decoration: _inputDeco(), controller: adepCtrl)),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: _Labeled('ADES', TextField(decoration: _inputDeco(), controller: adesCtrl)),
                                ),
                              ],
                            ),
                          ]),

                          _divider(),

                          _section([
                            _Labeled('Tags', TextField(decoration: _inputDeco(), controller: tagsCtrl)),
                          ]),
                        ],
                      ),
                    ),
                  ),

                  // RIGHT RESULTS
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: allResults.isEmpty
                              ? _emptyState()
                              : ListView.separated(
                                  padding: const EdgeInsets.all(12),
                                  itemBuilder: (_, i) {
                                    final f = allResults[i];
                                    final isSel = selectedIds.contains(f.id);
                                    return ListTile(
                                      dense: true,
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                                      leading: Checkbox(
                                        value: isSel,
                                        onChanged: (v) {
                                          setState(() {
                                            if (v == true) {
                                              selectedIds.add(f.id);
                                            } else {
                                              selectedIds.remove(f.id);
                                            }
                                          });
                                        },
                                        visualDensity: VisualDensity.compact,
                                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      title: Text('${f.flightNo}  ${f.adep}→${f.ades}  '
                                          '${_timeStr(f.stdUtc)}-${_timeStr(f.staUtc)}'),
                                      subtitle: Text('${f.tail}   ${_fmt(f.stdUtc)}'),
                                      trailing: const Icon(Icons.chevron_right),
                                      onTap: () {
                                        setState(() {
                                          if (isSel) {
                                            selectedIds.remove(f.id);
                                          } else {
                                            selectedIds.add(f.id);
                                          }
                                        });
                                      },
                                    );
                                  },
                                  separatorBuilder: (_, __) => Divider(color: Colors.grey.shade300),
                                  itemCount: allResults.length,
                                ),
                        ),
                        Container(
                          height: 56,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F7FA),
                            border: Border(top: BorderSide(color: Colors.grey.shade300)),
                          ),
                          child: Row(
                            children: [
                              OutlinedButton(
                                onPressed: allResults.isEmpty ? null : _clearAllResults,
                                child: const Text('CLEAR ALL'),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: allResults.isEmpty ? null : _selectAllResults,
                                child: const Text('SELECT ALL'),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '${selectedIds.length} selected   ${allResults.length} results',
                                style: const TextStyle(fontSize: 12),
                              ),
                              const Spacer(),
                              OutlinedButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('CANCEL'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: selectedIds.isEmpty ? null : () {/* seçimi uygula */},
                                child: const Text('SELECT'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Empty-state widget (ikon + mesaj)
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.info_outline, size: 60, color: Colors.black.withValues(alpha: 0.25)),
          const SizedBox(height: 8),
          const Text(
            "There aren't any flights matching your selection.",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Common section box (left panel)
  Widget _section(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }

  Widget _divider() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Divider(color: Colors.grey.shade300),
      );

  // Label + field vertically stacked
  Widget _Labeled(String label, Widget field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade800)),
        const SizedBox(height: 6),
        field,
      ],
    );
  }

  InputDecoration _inputDeco({Widget? suffix}) {
    return InputDecoration(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      suffixIcon: suffix,
    );
  }

  String _timeStr(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h$m';
    // Görselde 0600/1200 gibi; istersek ':' koymadan gösteriyoruz.
  }
}

// basit model (mock sonuç listesi için)
class _FlightRow {
  final String id;
  final String flightNo;
  final String tail;
  final String adep;
  final String ades;
  final DateTime stdUtc;
  final DateTime staUtc;

  _FlightRow({
    required this.id,
    required this.flightNo,
    required this.tail,
    required this.adep,
    required this.ades,
    required this.stdUtc,
    required this.staUtc,
  });
}
