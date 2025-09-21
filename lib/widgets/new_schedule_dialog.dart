import 'package:flutter/material.dart';

class NewScheduleDialog extends StatefulWidget {
  const NewScheduleDialog({super.key});

  @override
  State<NewScheduleDialog> createState() => _NewScheduleDialogState();
}

class _NewScheduleDialogState extends State<NewScheduleDialog> {
  // UTC / LT toggle
  bool useUtc = true;

  // Üst form alanları
  final TextEditingController versionCtrl = TextEditingController(text: 'Main');
  final TextEditingController fromCtrl = TextEditingController();
  final TextEditingController toDateCtrl = TextEditingController();
  final TextEditingController blockHoursCtrl = TextEditingController();
  String? aircraftValue = '---';
  String? rotationValue = '---';
  String? icaoTypeValue = 'Scheduled';
  final TextEditingController tagsCtrl = TextEditingController();

  // Haftalık tekrar kutuları
  final Map<String, bool> weekdays = {
    'Mon': false, 'Tue': false, 'Wed': false, 'Thu': false,
    'Fri': false, 'Sat': false, 'Sun': false,
  };

  // Schedule satırı alanları (maket)
  final TextEditingController flightNoCtrl = TextEditingController();
  final TextEditingController stdCtrl = TextEditingController();
  final TextEditingController adepCtrl = TextEditingController(text: 'Z');
  final TextEditingController adesCtrl = TextEditingController();
  final TextEditingController staCtrl = TextEditingController();
  final TextEditingController altnCtrl = TextEditingController();
  final TextEditingController altn2Ctrl = TextEditingController();
  final TextEditingController adepSlotCtrl = TextEditingController(text: 'Z');
  final TextEditingController adesSlotCtrl = TextEditingController(text: 'Z');
  final TextEditingController distanceCtrl = TextEditingController();
  bool ferry = false;

  @override
  void dispose() {
    versionCtrl.dispose();
    fromCtrl.dispose();
    toDateCtrl.dispose();
    blockHoursCtrl.dispose();
    tagsCtrl.dispose();
    flightNoCtrl.dispose();
    stdCtrl.dispose();
    adepCtrl.dispose();
    adesCtrl.dispose();
    staCtrl.dispose();
    altnCtrl.dispose();
    altn2Ctrl.dispose();
    adepSlotCtrl.dispose();
    adesSlotCtrl.dispose();
    distanceCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(TextEditingController target) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 3),
      initialDate: now,
    );
    if (picked != null) {
      target.text = '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/'
          '${picked.year}';
      setState(() {});
    }
  }

  void _selectAllWeekdays(bool v) {
    for (final k in weekdays.keys) {
      weekdays[k] = v;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1280),
        child: Material(
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ===== Başlık Barı =====
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                ),
                child: Row(
                  children: [
                    const Text(
                      'New Schedule',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('UTC', style: TextStyle(fontSize: 12)),
                      selected: useUtc,
                      onSelected: (_) => setState(() => useUtc = true),
                      selectedColor: const Color(0xFF1E6BA8).withValues(alpha: 0.12),
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(width: 4),
                    ChoiceChip(
                      label: const Text('LT', style: TextStyle(fontSize: 12)),
                      selected: !useUtc,
                      onSelected: (_) => setState(() => useUtc = false),
                      selectedColor: const Color(0xFF1E6BA8).withValues(alpha: 0.12),
                      visualDensity: VisualDensity.compact,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, size: 18),
                      tooltip: 'Close',
                    )
                  ],
                ),
              ),

              // ===== İçerik =====
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ÜST FORM SATIRI
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _LabeledBox(
                          label: 'Version',
                          child: _smallField(versionCtrl, readOnly: true),
                          width: 130,
                        ),
                        _LabeledBox(
                          label: 'From',
                          child: _smallField(
                            fromCtrl,
                            suffix: Icons.calendar_today,
                            onSuffixTap: () => _pickDate(fromCtrl),
                          ),
                          width: 130,
                        ),
                        _LabeledBox(
                          label: 'To date  |  Block hours',
                          child: Row(
                            children: [
                              Expanded(
                                child: _smallField(
                                  toDateCtrl,
                                  suffix: Icons.calendar_today,
                                  onSuffixTap: () => _pickDate(toDateCtrl),
                                ),
                              ),
                              const SizedBox(width: 6),
                              SizedBox(width: 72, child: _smallField(blockHoursCtrl, hint: '')),
                            ],
                          ),
                          width: 230,
                        ),
                        _LabeledBox(
                          label: 'Aircraft',
                          child: _smallDropdown(
                            value: aircraftValue,
                            items: const ['---', 'TC-ACA', 'TC-ARC', 'TC-ARD', 'TC-FRK'],
                            onChanged: (v) => setState(() => aircraftValue = v),
                          ),
                          width: 140,
                        ),
                        _LabeledBox(
                          label: 'Rotation',
                          child: _smallDropdown(
                            value: rotationValue,
                            items: const ['---', 'R1', 'R2', 'R3'],
                            onChanged: (v) => setState(() => rotationValue = v),
                          ),
                          width: 140,
                        ),
                        _LabeledBox(
                          label: 'ICAO Type',
                          child: _smallDropdown(
                            value: icaoTypeValue,
                            items: const ['Scheduled', 'Charter', 'Training'],
                            onChanged: (v) => setState(() => icaoTypeValue = v),
                          ),
                          width: 150,
                        ),
                        _LabeledBox(
                          label: 'Tags',
                          child: _smallField(tagsCtrl),
                          width: 140,
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    Divider(color: Colors.grey.shade300),

                    // ===== Repeat schedule on =====
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 6.0, top: 2),
                        child: Text(
                          'Repeat schedule on',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        ...weekdays.entries.map((e) => Padding(
                              padding: const EdgeInsets.only(right: 10.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Checkbox(
                                    value: e.value,
                                    onChanged: (v) =>
                                        setState(() => weekdays[e.key] = v ?? false),
                                    visualDensity: VisualDensity.compact,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  Text(e.key, style: const TextStyle(fontSize: 12)),
                                ],
                              ),
                            )),
                        const Spacer(),
                        TextButton(
                          onPressed: () => _selectAllWeekdays(true),
                          child: const Text('Select All', style: TextStyle(fontSize: 12)),
                        ),
                        const SizedBox(width: 6),
                        TextButton(
                          onPressed: () => _selectAllWeekdays(false),
                          child: const Text('Select None', style: TextStyle(fontSize: 12)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),
                    Divider(color: Colors.grey.shade300),

                    // ===== Schedule başlığı =====
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 6.0),
                        child: Text(
                          'Schedule',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ),

                    // ===== Tablovari tek satır — daraltılmış sütunlar =====
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _colLabelValue('Day Shift',
                              const Text('N/A', style: TextStyle(fontSize: 12)),
                              width: 70),
                          _colLabelField('Flight No', _smallField(flightNoCtrl), width: 90),
                          _colLabelField('STD', _smallField(stdCtrl), width: 80),
                          _colLabelField('ADEP', _smallField(adepCtrl), width: 70),
                          _colLabelField('ADES', _smallField(adesCtrl), width: 70),
                          _colLabelField('STA', _smallField(staCtrl), width: 80),
                          _colLabelField('ALTN', _smallField(altnCtrl), width: 80),
                          _colLabelField('ALTN2', _smallField(altn2Ctrl), width: 80),
                          _colLabelField('ADEP Slot', _smallField(adepSlotCtrl), width: 80),
                          _colLabelField('ADES Slot', _smallField(adesSlotCtrl), width: 80),
                          _colLabelField('Distance', _smallField(distanceCtrl), width: 80),
                          // Ferry
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const _ColLabel('Ferry', fontSize: 11),
                                SizedBox(
                                  width: 52,
                                  child: Checkbox(
                                    value: ferry,
                                    onChanged: (v) =>
                                        setState(() => ferry = v ?? false),
                                    visualDensity: VisualDensity.compact,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Actions
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const _ColLabel('Actions', fontSize: 11),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {},
                                      icon: const Icon(Icons.add, size: 18),
                                      tooltip: 'Add row',
                                    ),
                                    const SizedBox(width: 4),
                                    OutlinedButton(
                                      onPressed: () {},
                                      style: OutlinedButton.styleFrom(
                                        visualDensity: VisualDensity.compact,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 8),
                                      ),
                                      child: const Text('MORE',
                                          style: TextStyle(fontSize: 12)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),

              // ===== Alt butonlar =====
              Container(
                padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Row(
                  children: [
                    const Spacer(),
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                      child: const Text('CANCEL', style: TextStyle(fontSize: 12)),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: null, // maket — ileride validasyonla aktif olur
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                      ),
                      child: const Text('ADD SCHEDULE',
                          style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- yardımcı görünümler ----------
  Widget _smallDropdown({
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
      isDense: true,
      decoration: _inputDecoration(),
    );
  }

  Widget _smallField(
    TextEditingController ctrl, {
    String? hint,
    IconData? suffix,
    VoidCallback? onSuffixTap,
    bool readOnly = false,
  }) {
    return TextField(
      controller: ctrl,
      readOnly: readOnly || onSuffixTap != null,
      decoration: _inputDecoration(
        hint: hint,
        suffix: suffix == null
            ? null
            : InkWell(
                onTap: onSuffixTap,
                child: Icon(suffix, size: 16),
              ),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint, Widget? suffix}) {
    return InputDecoration(
      isDense: true,
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      suffixIcon: suffix,
    );
  }

  Widget _colLabelField(String label, Widget field, {double width = 90}) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ColLabel(label, fontSize: 11),
          SizedBox(width: width, child: field),
        ],
      ),
    );
  }

  Widget _colLabelValue(String label, Widget value, {double width = 70}) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ColLabel(label, fontSize: 11),
          Container(
            alignment: Alignment.centerLeft,
            width: width,
            height: 36,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: value,
          ),
        ],
      ),
    );
  }
}

class _LabeledBox extends StatelessWidget {
  final String label;
  final Widget child;
  final double? width;
  const _LabeledBox({required this.label, required this.child, this.width});

  @override
  Widget build(BuildContext context) {
    final box = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style:
              TextStyle(fontWeight: FontWeight.w600, color: Colors.grey.shade800),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
    return width == null ? box : SizedBox(width: width, child: box);
  }
}

class _ColLabel extends StatelessWidget {
  final String text;
  final double fontSize;
  const _ColLabel(this.text, {this.fontSize = 12});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }
}
