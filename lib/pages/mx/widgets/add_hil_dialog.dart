import 'package:flutter/material.dart';

/// MX ▸ Hold Item List ▸ ADD NEW HIL
/// Görseldeki form alanlarının tamamını içerir.
class AddHilDialog extends StatefulWidget {
  const AddHilDialog({super.key});

  @override
  State<AddHilDialog> createState() => _AddHilDialogState();
}

class _AddHilDialogState extends State<AddHilDialog> {
  final _form = GlobalKey<FormState>();

  // ---- Fields
  String _aircraft = '';
  final _foundBy = TextEditingController();
  final _date = TextEditingController();
  final _desc = TextEditingController();
  final _dueDate = TextEditingController();
  final _extDueDate = TextEditingController();
  final _techLogBook = TextEditingController();
  final _techLogPage = TextEditingController();
  final _hilItemNo = TextEditingController();
  final _book = TextEditingController();
  final _page = TextEditingController();
  final _refWo = TextEditingController();
  final _melItemNo = TextEditingController();
  String _melCat = 'NONE';
  String _entryType = 'WORK DEFERRED';
  final _dueTah = TextEditingController();
  final _dueTac = TextEditingController();
  String _flightLimit = 'TBC'; // YES / NO / TBC
  final _limitations = TextEditingController();
  bool _partsOrdered = false;
  bool _corrected = false;
  final _dateCW = TextEditingController();
  final _pnOff = TextEditingController();
  final _snOff = TextEditingController();
  final _pnOn = TextEditingController();
  final _snOn = TextEditingController();
  final _workDoneBy = TextEditingController();
  final _inspectedBy = TextEditingController();
  final _releaseToService = TextEditingController();
  final _signedBy = TextEditingController();
  String _procedure = 'NONE'; // OPS / MAINT / OPS/MAINT / NONE
  final _correctiveActions = TextEditingController();

  final _aircraftList = const ['TC-ARC', 'TC-ACA', 'TC-ARD', 'T7-EWET', 'TC-FRK'];
  final _cats = const ['NONE', 'A', 'B', 'C', 'D'];
  final _entryTypes = const [
    'WORK DEFERRED',
    'MEL APPLIED',
    'INSPECTION',
    'REPAIR',
    'OTHER'
  ];

  @override
  void dispose() {
    for (final c in [
      _foundBy,_date,_desc,_dueDate,_extDueDate,_techLogBook,_techLogPage,
      _hilItemNo,_book,_page,_refWo,_melItemNo,_dueTah,_dueTac,_limitations,
      _dateCW,_pnOff,_snOff,_pnOn,_snOn,_workDoneBy,_inspectedBy,
      _releaseToService,_signedBy,_correctiveActions
    ]) { c.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Material(
          color: Colors.white,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  height: 46,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      const Text('Add new HIL',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                        tooltip: 'Close',
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),

                // Body
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                    child: LayoutBuilder(builder: (ctx, c) {
                      final twoCol = c.maxWidth >= 980;
                      final colW = twoCol ? (c.maxWidth - 16) / 2 : c.maxWidth;
                      const gap = SizedBox(width: 16, height: 12);

                      Widget col(List<Widget> children) => SizedBox(
                            width: colW,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: children
                                  .expand((w) => [w, const SizedBox(height: 10)])
                                  .toList(),
                            ),
                          );

                      // satır tek seferde yerleştirme için wrap
                      return Wrap(
                        spacing: 16,
                        children: [
                          // SOL SÜTUN
                          col([
                            _labeled('Aircraft', _dropdown(
                              value: _aircraft.isEmpty ? null : _aircraft,
                              hint: '--',
                              items: _aircraftList,
                              onChanged: (v) => setState(() => _aircraft = v ?? ''),
                              suffix: Icons.search,
                            )),
                            _labeled('Found by', _input(_foundBy)),
                            _labeled('Date', _dateField(_date)),
                            _labeled('Discrepancy description',
                                _multiline(_desc, 3)),
                            Row(children: [
                              Expanded(child: _labeled('Due date', _dateField(_dueDate))),
                              gap,
                              Expanded(child: _labeled('Extension due date', _dateField(_extDueDate))),
                            ]),
                            _labeled('Corrected', Row(
                              children: [
                                Checkbox(
                                  value: _corrected,
                                  onChanged: (v) => setState(() => _corrected = v ?? false),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            )),
                            _labeled('Date c/w', _dateField(_dateCW)),
                            _labeled('Procedure iaw MEL item',
                              _chipGroup(
                                values: const ['OPS','MAINT','OPS/MAINT','NONE'],
                                selected: _procedure,
                                onSelected: (v) => setState(() => _procedure = v),
                              ),
                            ),
                            Row(children: [
                              Expanded(child: _labeled('Tech log - book', _input(_techLogBook))),
                              gap,
                              Expanded(child: _labeled('Tech log - page', _input(_techLogPage))),
                            ]),
                            _labeled('Files', _fileDrop()),
                          ]),

                          // SAĞ SÜTUN
                          col([
                            Row(children: [
                              Expanded(child: _labeled('HIL Item No.', _input(_hilItemNo))),
                              gap,
                              _labeled('Parts ordered',
                                Checkbox(
                                  value: _partsOrdered,
                                  onChanged: (v) => setState(() => _partsOrdered = v ?? false),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ),
                            ]),
                            Row(children: [
                              Expanded(child: _labeled('Book', _input(_book))),
                              gap,
                              Expanded(child: _labeled('Page', _input(_page))),
                            ]),
                            Row(children: [
                              Expanded(child: _labeled('Reference W/O - Task', _input(_refWo))),
                              gap,
                              Expanded(child: _labeled('MEL Item No.', _input(_melItemNo))),
                            ]),
                            Row(children: [
                              Expanded(child: _labeled('Cat', _dropdown(
                                value: _melCat, items: _cats,
                                onChanged: (v) => setState(() => _melCat = v ?? 'NONE'),
                              ))),
                              gap,
                              Expanded(child: _labeled('Entry type', _dropdown(
                                value: _entryType, items: _entryTypes,
                                onChanged: (v) => setState(() => _entryType = v ?? _entryType),
                              ))),
                            ]),
                            Row(children: [
                              Expanded(child: _labeled('Due TAH', _input(_dueTah))),
                              gap,
                              Expanded(child: _labeled('Due TAC', _input(_dueTac))),
                            ]),
                            _labeled('Flight limitations',
                              _threeStateChips(
                                selected: _flightLimit,
                                onChanged: (v) => setState(() => _flightLimit = v),
                              ),
                            ),
                            _labeled('Limitations', _multiline(_limitations, 3)),
                            Row(children: [
                              Expanded(child: _labeled('P/N Off', _input(_pnOff))),
                              gap,
                              Expanded(child: _labeled('Work done by', _input(_workDoneBy))),
                            ]),
                            Row(children: [
                              Expanded(child: _labeled('S/N Off', _input(_snOff))),
                              gap,
                              Expanded(child: _labeled('Inspected by', _input(_inspectedBy))),
                            ]),
                            Row(children: [
                              Expanded(child: _labeled('P/N On', _input(_pnOn))),
                              gap,
                              Expanded(child: _labeled('Part 145 Release to Service', _input(_releaseToService))),
                            ]),
                            Row(children: [
                              Expanded(child: _labeled('S/N On', _input(_snOn))),
                              gap,
                              Expanded(child: _labeled('Signed by', _input(_signedBy))),
                            ]),
                            _labeled('Corrective actions', _multiline(_correctiveActions, 3)),
                          ]),
                        ],
                      );
                    }),
                  ),
                ),

                const Divider(height: 1),
                // Footer
                Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('CANCEL'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8BC34A),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('SAVE'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /* ------------------------------- helpers ------------------------------- */

  void _save() {
    // Gerekli alan doğrulamaları istenirse buraya eklenir
    Navigator.pop(context);
  }

  Widget _labeled(String label, Widget field) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.black87)),
          const SizedBox(height: 4),
          field,
        ],
      );

  InputDecoration _dec({String? hint, IconData? suffix}) => InputDecoration(
        isDense: true,
        hintText: hint,
        suffixIcon: suffix == null ? null : Icon(suffix, size: 18),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      );

  Widget _input(TextEditingController c) =>
      TextField(controller: c, decoration: _dec());

  Widget _multiline(TextEditingController c, int lines) => TextField(
        controller: c,
        minLines: lines,
        maxLines: lines,
        decoration: _dec(),
      );

  Widget _dateField(TextEditingController c) => TextField(
        controller: c,
        readOnly: true,
        decoration: _dec(suffix: Icons.calendar_today),
        onTap: () async {
          final now = DateTime.now();
          final picked = await showDatePicker(
            context: context,
            initialDate: now,
            firstDate: DateTime(now.year - 2),
            lastDate: DateTime(now.year + 3),
          );
          if (picked != null) {
            c.text =
                '${picked.day.toString().padLeft(2, '0')} ${_month(picked.month)} ${picked.year}';
          }
        },
      );

  Widget _dropdown<T>({
    required List<T> items,
    T? value,
    String? hint,
    required ValueChanged<T?> onChanged,
    IconData? suffix,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items
          .map((e) => DropdownMenuItem<T>(value: e, child: Text('$e')))
          .toList(),
      onChanged: onChanged,
      isDense: true,
      decoration: _dec(hint: hint, suffix: suffix),
    );
  }

  Widget _threeStateChips({
    required String selected, // YES / NO / TBC
    required ValueChanged<String> onChanged,
  }) {
    Widget chip(String t) {
      final active = selected == t;
      return InkWell(
        onTap: () => onChanged(t),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF1E6BA8) : Colors.white,
            border: Border.all(color: const Color(0xFFBFD3EA)),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            t,
            style: TextStyle(
              fontSize: 11,
              color: active ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    return Row(children: ['YES', 'NO', 'TBC'].map(chip).toList());
  }

  Widget _chipGroup({
    required List<String> values,
    required String selected,
    required ValueChanged<String> onSelected,
  }) {
    return Wrap(
      spacing: 6,
      children: values.map((v) {
        final active = selected == v;
        return InkWell(
          onTap: () => onSelected(v),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: active ? const Color(0xFF1E6BA8) : Colors.white,
              border: Border.all(color: const Color(0xFFBFD3EA)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              v,
              style: TextStyle(
                fontSize: 11,
                color: active ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _fileDrop() => Container(
        height: 74,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE0E6EF)),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () {}, // TODO: file picker/storage
              icon: const Icon(Icons.upload_file, size: 18),
              label: const Text('UPLOAD FILES'),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'You can drag & drop files to this section.',
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ),
          ],
        ),
      );

  String _month(int m) {
    const names = [
      'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'
    ];
    return names[m - 1];
  }
}
