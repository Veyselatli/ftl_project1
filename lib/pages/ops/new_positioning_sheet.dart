// lib/pages/ops/new_positioning_sheet.dart
import 'package:flutter/material.dart';

/// OPS > NEW POSITIONING  — görseldeki alt panelin birebir UI'si
Future<void> showNewPositioningSheet(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
    ),
    builder: (_) => const _NewPositioningSheet(),
  );
}

class _NewPositioningSheet extends StatefulWidget {
  const _NewPositioningSheet({Key? key}) : super(key: key);

  @override
  State<_NewPositioningSheet> createState() => _NewPositioningSheetState();
}

class _NewPositioningSheetState extends State<_NewPositioningSheet> {
  final _formKey = GlobalKey<FormState>();

  // Header chips
  bool isUTC = true; // UTC / LT
  String status = 'CONFIRMED'; // CONFIRMED / OPTION

  // Top row fields (Name, Type, Date, STD, ADEP, ADES, STA, Duration)
  final TextEditingController nameCtrl = TextEditingController();
  String typeValue = 'Other';
  DateTime? date; // sadece gün
  TimeOfDay? std;
  TimeOfDay? sta;
  final TextEditingController adepCtrl = TextEditingController();
  final TextEditingController adesCtrl = TextEditingController();
  final TextEditingController durationCtrl = TextEditingController(text: '---');

  // Crew
  final List<String> crewOptions = const ['---', 'Capt. A. Pilot', 'FO B. Pilot', 'Cabin C. Crew'];
  String crewSelected = '---';

  // Add driver
  bool showDriver = false;
  final TextEditingController driverCtrl = TextEditingController();

  // Next positioning with same crew
  bool addNextWithSameCrew = false;

  // ------- Helpers
  String _fmtTime(TimeOfDay? t) {
    if (t == null) return '---';
    final hh = t.hour.toString().padLeft(2, '0');
    final mm = t.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  static const List<String> _monAbbr = [
    'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'
  ];
  String _fmtDate(DateTime? d) {
    if (d == null) return '---';
    final dd = d.day.toString().padLeft(2, '0');
    final mon = _monAbbr[d.month - 1];
    final yyyy = d.year.toString();
    return '$dd $mon $yyyy';
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: date ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
      helpText: 'Select Date',
    );
    if (picked != null) setState(() => date = picked);
  }

  Future<void> _pickTime({required bool isStd}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStd ? (std ?? const TimeOfDay(hour: 10, minute: 00))
                         : (sta ?? const TimeOfDay(hour: 12, minute: 00)),
      helpText: isStd ? 'Select STD' : 'Select STA',
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (picked != null) {
      setState(() {
        if (isStd) {
          std = picked;
        } else {
          sta = picked;
        }
        _recalcDuration();
      });
    }
  }

  void _recalcDuration() {
    if (std == null || sta == null) {
      durationCtrl.text = '---';
      return;
    }
    final start = std!;
    var end = sta!;
    int startMin = start.hour * 60 + start.minute;
    int endMin = end.hour * 60 + end.minute;
    if (endMin < startMin) endMin += 24 * 60; // gece aşımı
    final diff = endMin - startMin;
    final h = (diff ~/ 60).toString().padLeft(2, '0');
    final m = (diff % 60).toString().padLeft(2, '0');
    durationCtrl.text = '$h:$m';
  }

  InputDecoration _cellDec(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    );
  }

  Widget _headerBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FB), // çok açık mavi
        border: Border(
          bottom: BorderSide(color: const Color(0xFFD0DBEA)),
        ),
      ),
      child: Row(
        children: [
          const Text(
            'EDIT POSITIONING',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              letterSpacing: .5,
              color: Color(0xFF3A5A87),
            ),
          ),
          const SizedBox(width: 10),
          Wrap(
            spacing: 6,
            children: [
              ChoiceChip(
                label: const Text('UTC'),
                selected: isUTC,
                onSelected: (_) => setState(() => isUTC = true),
                selectedColor: const Color(0xFF3498DB).withOpacity(.14),
                labelStyle: TextStyle(color: isUTC ? const Color(0xFF3498DB) : Colors.black87),
                side: BorderSide(color: isUTC ? const Color(0xFF3498DB) : Colors.grey.shade400),
                visualDensity: VisualDensity.compact,
              ),
              ChoiceChip(
                label: const Text('LT'),
                selected: !isUTC,
                onSelected: (_) => setState(() => isUTC = false),
                selectedColor: const Color(0xFF3498DB).withOpacity(.14),
                labelStyle: TextStyle(color: !isUTC ? const Color(0xFF3498DB) : Colors.black87),
                side: BorderSide(color: !isUTC ? const Color(0xFF3498DB) : Colors.grey.shade400),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(width: 12),
          const Text('STATUS', style: TextStyle(color: Colors.black54)),
          const SizedBox(width: 8),
          Wrap(
            spacing: 6,
            children: [
              ChoiceChip(
                label: const Text('CONFIRMED'),
                selected: status == 'CONFIRMED',
                onSelected: (_) => setState(() => status = 'CONFIRMED'),
                selectedColor: const Color(0xFF27AE60).withOpacity(.14),
                labelStyle: TextStyle(
                  color: status == 'CONFIRMED' ? const Color(0xFF27AE60) : Colors.black87,
                ),
                side: BorderSide(
                  color: status == 'CONFIRMED' ? const Color(0xFF27AE60) : Colors.grey.shade400,
                ),
                visualDensity: VisualDensity.compact,
              ),
              ChoiceChip(
                label: const Text('OPTION'),
                selected: status == 'OPTION',
                onSelected: (_) => setState(() => status = 'OPTION'),
                selectedColor: const Color(0xFFB0B7C3).withOpacity(.26),
                labelStyle: TextStyle(
                  color: status == 'OPTION' ? const Color(0xFF6C7A89) : Colors.black87,
                ),
                side: BorderSide(
                  color: status == 'OPTION' ? const Color(0xFFB0B7C3) : Colors.grey.shade400,
                ),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.close, color: Colors.black54),
            tooltip: 'Close',
          ),
        ],
      ),
    );
  }

  Widget _panelWrap(Widget child) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFF),
        border: Border.all(color: const Color(0xFFD6E1EF)),
      ),
      child: child,
    );
  }

  Widget _topGrid() {
    // Yatay scroll; başlıklarda Name, Type, Date, STD, Departure, Destination, STA, Duration
    return _panelWrap(
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 1200),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 220,
                child: TextFormField(
                  controller: nameCtrl,
                  decoration: _cellDec('Name'),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 160,
                child: DropdownButtonFormField<String>(
                  value: typeValue,
                  items: const [
                    DropdownMenuItem(value: 'Other', child: Text('Other')),
                    DropdownMenuItem(value: 'Deadhead', child: Text('Deadhead')),
                    DropdownMenuItem(value: 'Taxi', child: Text('Taxi')),
                    DropdownMenuItem(value: 'Ferry', child: Text('Ferry')),
                  ],
                  onChanged: (v) => setState(() => typeValue = v ?? 'Other'),
                  decoration: _cellDec('Type'),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 160,
                child: InkWell(
                  onTap: _pickDate,
                  child: InputDecorator(
                    decoration: _cellDec('Date'),
                    child: Text(_fmtDate(date)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 140,
                child: InkWell(
                  onTap: () => _pickTime(isStd: true),
                  child: InputDecorator(
                    decoration: _cellDec('STD'),
                    child: Text(_fmtTime(std)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 140,
                child: TextFormField(
                  controller: adepCtrl,
                  textCapitalization: TextCapitalization.characters,
                  decoration: _cellDec('Departure'),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 140,
                child: TextFormField(
                  controller: adesCtrl,
                  textCapitalization: TextCapitalization.characters,
                  decoration: _cellDec('Destination'),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 140,
                child: InkWell(
                  onTap: () => _pickTime(isStd: false),
                  child: InputDecorator(
                    decoration: _cellDec('STA'),
                    child: Text(_fmtTime(sta)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 120,
                child: TextFormField(
                  controller: durationCtrl,
                  readOnly: true,
                  decoration: _cellDec('Duration'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _crewBlock() {
    return _panelWrap(
      Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CREW
            Row(
              children: [
                const SizedBox(
                  width: 80,
                  child: Text('Crew', style: TextStyle(fontWeight: FontWeight.w600)),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 340,
                  child: DropdownButtonFormField<String>(
                    value: crewSelected,
                    items: crewOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => crewSelected = v ?? crewSelected),
                    decoration: const InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Add driver
                TextButton(
                  onPressed: () => setState(() => showDriver = !showDriver),
                  child: const Text('Add driver'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (showDriver)
              Padding(
                padding: const EdgeInsets.only(left: 92),
                child: SizedBox(
                  width: 340,
                  child: TextFormField(
                    controller: driverCtrl,
                    decoration: _cellDec('Driver name'),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            // Next positioning with same crew
            Row(
              children: [
                const SizedBox(width: 80),
                Checkbox(
                  value: addNextWithSameCrew,
                  onChanged: (v) => setState(() => addNextWithSameCrew = v ?? false),
                ),
                const SizedBox(width: 6),
                const Text('Add next positioning with the same crew'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionsBar() {
    final deleteEnabled = false; // yeni kayıt için pasif
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: const Color(0xFFD6E1EF))),
      ),
      child: Row(
        children: [
          FilledButton(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? true) {
                Navigator.of(context).pop();
              }
            },
            child: const Text('SAVE'),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: deleteEnabled ? () {} : null,
            child: const Text('DELETE POSITIONING'),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: const Text('CANCEL'),
          ),
          const Spacer(),
          // sağ tarafta tekrar (görsel hissi)
          FilledButton.tonal(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? true) {
                Navigator.of(context).pop();
              }
            },
            child: const Text('SAVE'),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: deleteEnabled ? () {} : null,
            child: const Text('DELETE POSITIONING'),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: const Text('CANCEL'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    adepCtrl.dispose();
    adesCtrl.dispose();
    durationCtrl.dispose();
    driverCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _headerBar(),
            _topGrid(),
            const Divider(height: 1, color: Color(0xFFD6E1EF)),
            _crewBlock(),
            _actionsBar(),
          ],
        ),
      ),
    );
  }
}
