import 'package:flutter/material.dart';

/// Add Maintenance formu (modal dialog)
class AddMaintenanceDialog extends StatefulWidget {
  const AddMaintenanceDialog({super.key});

  @override
  State<AddMaintenanceDialog> createState() => _AddMaintenanceDialogState();
}

class _AddMaintenanceDialogState extends State<AddMaintenanceDialog> {
  // --- Form state ---
  final _formKey = GlobalKey<FormState>();

  // Text controllers
  final _name = TextEditingController();
  final _airport = TextEditingController();
  final _supplier = TextEditingController();
  final _workOrder = TextEditingController();
  final _tags = TextEditingController();
  final _notes = TextEditingController();
  final _camTah = TextEditingController();
  final _camTac = TextEditingController();
  final _camDate = TextEditingController();
  final _estTah = TextEditingController();
  final _estTac = TextEditingController();
  final _cost = TextEditingController();
  final _fromDate = TextEditingController();
  final _fromTime = TextEditingController();
  final _toDate = TextEditingController();
  final _toTime = TextEditingController();

  // Dropdown state
  String _status = 'Open';
  String _aircraft = '';
  String _currency = 'USD';

  // Switch/checkbox
  bool _aog = false;
  bool _confirmed = false;
  bool _availableForCharter = false;

  // UTC/LT toggle
  bool _utcSelected = true;

  // Mock list
  final _aircraftList = const ['TC-ARC', 'TC-ACA', 'TC-ARD', 'T7-EWET', 'TC-FRK'];
  final _statuses = const ['Open', 'Planned', 'Closed'];
  final _currencies = const ['USD', 'EUR', 'TRY', 'GBP'];

  @override
  void dispose() {
    for (final c in [
      _name, _airport, _supplier, _workOrder, _tags, _notes,
      _camTah, _camTac, _camDate, _estTah, _estTac, _cost,
      _fromDate, _fromTime, _toDate, _toTime,
    ]) { c.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dialog = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 980),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          elevation: 8,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _header(context),
                const Divider(height: 1),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                    child: _formGrid(context),
                  ),
                ),
                const Divider(height: 1),
                _footer(context),
              ],
            ),
          ),
        ),
      ),
    );

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: dialog,
    );
  }

  /* ------------------------------- Header -------------------------------- */

  Widget _header(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          const Text('Scheduled Maintenance',
              style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          _chipToggle(
            left: 'UTC', right: 'LT',
            selectedLeft: _utcSelected,
            onChanged: (utc) => setState(() => _utcSelected = utc),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            tooltip: 'Close',
          ),
        ],
      ),
    );
  }

  /* ------------------------------ Form Grid ------------------------------ */

  Widget _formGrid(BuildContext context) {
    // İki sütun düzeni – küçük ekranda otomatik tek sütun
    return LayoutBuilder(builder: (ctx, c) {
      final colW = c.maxWidth >= 820 ? (c.maxWidth - 16) / 2 : c.maxWidth;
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

      return Wrap(
        spacing: 16,
        runSpacing: 0,
        children: [
          col([
            _labeled('Name', _input(_name)),
            _labeled('Aircraft', _dropdown<String>(
              value: _aircraft.isEmpty ? null : _aircraft,
              hint: '—',
              items: _aircraftList,
              onChanged: (v) => setState(() => _aircraft = v ?? ''),
            )),
            _labeled('Work order', _input(_workOrder)),
            _checkboxRow(),
            Row(children: [
              Expanded(child: _labeled('Time Period  From', _dateField(_fromDate))),
              gap,
              SizedBox(width: 60, child: _labeled('Time', _timeField(_fromTime))),
              gap,
              Expanded(child: _labeled('To', _dateField(_toDate))),
              gap,
              SizedBox(width: 60, child: _labeled('Time', _timeField(_toTime))),
            ]),
            Row(children: [
              Expanded(child: _labeled('CAM limits  TAH', _small(_camTah))),
              gap,
              Expanded(child: _labeled('TAC', _small(_camTac))),
              gap,
              Expanded(child: _labeled('Date', _dateField(_camDate))),
            ]),
            Row(children: [
              Expanded(child: _labeled('Maintenance Cost', _small(_cost))),
              gap,
              SizedBox(
                width: 96,
                child: _labeled(' ', _dropdown(
                  value: _currency,
                  items: _currencies,
                  onChanged: (v) => setState(() => _currency = v ?? 'USD'),
                )),
              ),
            ]),
            _labeled('Tags', _input(_tags)),
          ]),
          col([
            _labeled('Status', _dropdown(
              value: _status,
              items: _statuses,
              onChanged: (v) => setState(() => _status = v ?? _status),
            )),
            _labeled('Airport', _input(_airport)),
            _labeled('Supplier / Facility', _input(_supplier)),
            const SizedBox(height: 40),
            Row(children: [
              Expanded(child: _labeled('Estimated  TAH', _small(_estTah))),
              gap,
              Expanded(child: _labeled('TAC', _small(_estTac))),
            ]),
            _labeled('Notes', _multiline(_notes, minLines: 4)),
            _labeled('Files', _uploadDrop()),
          ]),
        ],
      );
    });
  }

  /* -------------------------------- Footer ------------------------------- */

  Widget _footer(BuildContext context) {
    return Container(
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
            onPressed: _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEAEFF5),
              foregroundColor: Colors.black87,
            ),
            child: const Text('CREATE'),
          ),
        ],
      ),
    );
  }

  /* --------------------------------- UI helpers --------------------------------- */

  Widget _labeled(String label, Widget field) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 12, color: Colors.black87)),
          const SizedBox(height: 4),
          field,
        ],
      );

  Widget _input(TextEditingController c) => TextField(
        controller: c,
        decoration: _dec(),
      );

  Widget _small(TextEditingController c) => TextField(
        controller: c,
        textAlign: TextAlign.left,
        decoration: _dec(),
      );

  Widget _multiline(TextEditingController c, {int minLines = 3}) => TextField(
        controller: c,
        minLines: minLines,
        maxLines: 8,
        decoration: _dec(),
      );

  Widget _dateField(TextEditingController c) => TextField(
        controller: c,
        decoration: _dec(icon: Icons.calendar_today_outlined),
        readOnly: true,
        onTap: () async {
          final now = DateTime.now();
          final picked = await showDatePicker(
            context: context,
            initialDate: now,
            firstDate: DateTime(now.year - 2),
            lastDate: DateTime(now.year + 3),
          );
          if (picked != null) {
            c.text = '${picked.day.toString().padLeft(2, '0')} '
                '${_month(picked.month)} ${picked.year}';
          }
        },
      );

  Widget _timeField(TextEditingController c) => TextField(
        controller: c,
        decoration: _dec(icon: Icons.access_time),
        readOnly: true,
        onTap: () async {
          final picked = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
            builder: (ctx, child) => MediaQuery(
              data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true),
              child: child!,
            ),
          );
          if (picked != null) {
            c.text = picked.format(context);
          }
        },
      );

  Widget _dropdown<T>({
    required List<T> items,
    T? value,
    String? hint,
    required ValueChanged<T?> onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items
          .map((e) => DropdownMenuItem<T>(value: e, child: Text('$e')))
          .toList(),
      onChanged: onChanged,
      isDense: true,
      decoration: _dec(hint: hint),
    );
  }

  Widget _checkboxRow() {
    return Row(
      children: [
        _check('Aircraft On Ground', _aog, (v) => setState(() => _aog = v)),
        const SizedBox(width: 16),
        _check('Confirmed', _confirmed, (v) => setState(() => _confirmed = v)),
        const SizedBox(width: 16),
        _check('Available For Charter', _availableForCharter,
            (v) => setState(() => _availableForCharter = v)),
      ],
    );
  }

  Widget _check(String label, bool value, ValueChanged<bool> onChanged) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(value: value, onChanged: (v) => onChanged(v ?? false), visualDensity: VisualDensity.compact),
          Text(label),
        ],
      ),
    );
  }

  Widget _uploadDrop() {
    return Container(
      height: 74,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE0E6EF)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () {}, // TODO: file picker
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
  }

  InputDecoration _dec({IconData? icon, String? hint}) {
    return InputDecoration(
      isDense: true,
      hintText: hint,
      suffixIcon: icon == null ? null : Icon(icon, size: 18),
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
    );
  }

  String _month(int m) {
    const names = [
      'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'
    ];
    return names[m - 1];
  }

  Widget _chipToggle({
    required String left,
    required String right,
    required bool selectedLeft,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      height: 22,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFBFD3EA)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _chip(left, selectedLeft, () => onChanged(true)),
          _chip(right, !selectedLeft, () => onChanged(false)),
        ],
      ),
    );
  }

  Widget _chip(String text, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF1E6BA8) : Colors.transparent,
          borderRadius: BorderRadius.circular(2),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 11,
            color: active ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: backend’e kaydet
      Navigator.pop(context);
    }
  }
}
