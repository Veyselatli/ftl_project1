import 'package:flutter/material.dart';

class BlockTimeByFunctionPage extends StatefulWidget {
  const BlockTimeByFunctionPage({super.key, this.showTopBar = false});
  final bool showTopBar;

  @override
  State<BlockTimeByFunctionPage> createState() => _BlockTimeByFunctionPageState();
}

class _BlockTimeByFunctionPageState extends State<BlockTimeByFunctionPage> {
  // Filters (mock state)
  DateTime from = DateTime(2025, 9, 1);
  DateTime to = DateTime(2025, 9, 30);
  int year = 2025;
  int month = 9;
  bool typeE55P = true;
  bool typeH25B = true;
  bool typeGL5T = true;
  bool typeGLEX = true;
  bool includePositioning = true;
  String sortBy = 'surname';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Left content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  const Text(
                    'Block Time by Function',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 620,
                    height: 1,
                    color: Color(0xFFD8DFE8),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () {},
                    child: const Text('PDF Version',
                        style: TextStyle(color: Color(0xFF1E6BA8), decoration: TextDecoration.underline)),
                  ),
                  const SizedBox(height: 12),
                  _allTables(),
                ],
              ),
            ),
          ),

          // Right filter panel
          _filterPanel(),
        ],
      ),
    );
  }

  Widget _allTables() {
    final sections = <_FunctionSection>[
      _FunctionSection('CPT', const [
        _FuncRow(code: 'ERD', name: 'Kadir Erdayandi', legs: 1, block: '01:55'),
      ]),
      _FunctionSection('FO', const [
        _FuncRow(code: '', name: '', legs: 0, block: '00:00'),
      ]),
      _FunctionSection('FA', const [
        _FuncRow(code: '', name: '', legs: 0, block: '00:00'),
      ]),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < sections.length; i++) ...[
          _table(sections[i]),
          if (i != sections.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _table(_FunctionSection section) {
    // simple header row with section caption CPT
    BorderSide line = BorderSide(color: const Color(0xFFBCC7D8));
    TextStyle head = const TextStyle(fontWeight: FontWeight.w700, fontSize: 12);
    TextStyle cell = const TextStyle(fontSize: 12);
    TextStyle bold = const TextStyle(fontWeight: FontWeight.w700, fontSize: 12);

    Widget row(List<Widget> cells, {Color? color, Border? border}) => Container(
          decoration: BoxDecoration(color: color, border: border),
          child: Row(children: cells),
        );

    Widget h(String t, double w) => Container(
          width: w,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Text(t, style: head),
        );
    Widget c(String t, double w, {TextStyle? s}) => Container(
          width: w,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Text(t, style: s ?? cell),
        );

    const double wCode = 80;
    const double wName = 280;
    const double wLegs = 80;
    const double wBlock = 100;

    return Container(
      width: 620,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFCCD6E3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // section title line
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            alignment: Alignment.center,
            child: Text(section.title, style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
          // header
          row([
            h('Code', wCode),
            h('Person name', wName),
            h('Legs', wLegs),
            h('Block', wBlock),
          ],
              border: Border(
                top: line,
                bottom: line,
              )),
          // data row (mock)
          for (final r in section.rows)
            row([
              c(r.code, wCode),
              c(r.name, wName),
              c(r.legs.toString(), wLegs),
              c(r.block, wBlock),
            ]),
          // total row
          row([
            c('', wCode),
            c('Total', wName, s: bold),
            c(_totalLegs(section).toString(), wLegs, s: bold),
            c(_totalBlock(section), wBlock, s: bold),
          ], border: Border(top: BorderSide(color: Colors.black, width: 2))),
          const SizedBox(height: 6),
        ],
      ),
    );
  }

  int _totalLegs(_FunctionSection s) => s.rows.fold(0, (a, r) => a + r.legs);
  String _totalBlock(_FunctionSection s) {
    // very naive: if multiple rows, keep 'HH:MM' format by summing minutes
    int minutes = 0;
    for (final r in s.rows) {
      if (r.block.contains(':')) {
        final parts = r.block.split(':');
        final h = int.tryParse(parts[0]) ?? 0;
        final m = int.tryParse(parts[1]) ?? 0;
        minutes += h * 60 + m;
      }
    }
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  Widget _filterPanel() {
    return Container(
      width: 420,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3E6),
        border: Border.all(color: const Color(0xFF3A5A87)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 0)),
                child: const Text('hide filter', style: TextStyle(color: Color(0xFF1E6BA8))),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('« Earlier'),
                Text('Now'),
                Text('Later »'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _dateField('From', from)),
                const SizedBox(width: 8),
                Expanded(child: _dateField('To', to)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _monthPicker()),
                const SizedBox(width: 8),
                Expanded(child: _yearPicker()),
              ],
            ),
            const SizedBox(height: 10),
            const Text('Aircraft Type', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Wrap(spacing: 16, runSpacing: 4, children: [
              _check('E55P - Phenom 300', typeE55P, (v) => setState(() => typeE55P = v)),
              _check('H25B - Hawker 800XP', typeH25B, (v) => setState(() => typeH25B = v)),
              _check('GL5T - Global 5000', typeGL5T, (v) => setState(() => typeGL5T = v)),
              _check('GLEX - Global Express', typeGLEX, (v) => setState(() => typeGLEX = v)),
              _check('Positioning', includePositioning, (v) => setState(() => includePositioning = v)),
            ]),
            const SizedBox(height: 8),
            Row(
              children: [
                TextButton(onPressed: () => setState(() {
                  typeE55P = typeH25B = typeGL5T = typeGLEX = includePositioning = true;
                }), child: const Text('select all')),
                const SizedBox(width: 8),
                TextButton(onPressed: () => setState(() {
                  typeE55P = typeH25B = typeGL5T = typeGLEX = includePositioning = false;
                }), child: const Text('select none')),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Person'),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              items: const [
                DropdownMenuItem(value: '', child: Text('-- SELECT --')),
                DropdownMenuItem(value: 'ERD', child: Text('Kadir Erdayandi')),
              ],
              value: '',
              onChanged: (_) {},
            ),
            const SizedBox(height: 12),
            const Text('Sort by'),
            Row(children: [
              Radio<String>(value: 'surname', groupValue: sortBy, onChanged: (v) => setState(() => sortBy = v!)),
              const Text('Surname'),
              const SizedBox(width: 12),
              Radio<String>(value: 'flight', groupValue: sortBy, onChanged: (v) => setState(() => sortBy = v!)),
              const Text('Flight time'),
            ]),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton(onPressed: () {}, child: const Text('Show')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dateField(String label, DateTime value) {
    return TextFormField(
      readOnly: true,
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        border: const OutlineInputBorder(),
      ),
      controller: TextEditingController(text: _fmt(value)),
    );
  }

  Widget _monthPicker() {
    const months = [
      'January','February','March','April','May','June','July','August','September','October','November','December'
    ];
    return DropdownButtonFormField<int>(
      value: month,
      items: List.generate(12, (i) => DropdownMenuItem(value: i+1, child: Text(months[i]))),
      onChanged: (v) => setState(() => month = v ?? month),
      decoration: const InputDecoration(labelText: 'Month', isDense: true, border: OutlineInputBorder()),
    );
  }

  Widget _yearPicker() {
    return DropdownButtonFormField<int>(
      value: year,
      items: List.generate(6, (i) {
        final y = 2023 + i;
        return DropdownMenuItem(value: y, child: Text('$y'));
      }),
      onChanged: (v) => setState(() => year = v ?? year),
      decoration: const InputDecoration(labelText: 'Year', isDense: true, border: OutlineInputBorder()),
    );
  }

  Widget _check(String label, bool value, ValueChanged<bool> onChanged) {
    return SizedBox(
      width: 160,
      child: CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        dense: true,
        visualDensity: VisualDensity.compact,
        controlAffinity: ListTileControlAffinity.leading,
        value: value,
        onChanged: (v) => onChanged(v ?? false),
        title: Text(label, style: const TextStyle(fontSize: 12)),
      ),
    );
  }

  String _fmt(DateTime d) {
    const m = [
      '01','02','03','04','05','06','07','08','09','10','11','12'
    ];
    return '${d.day.toString().padLeft(2,'0')}-${m[d.month-1]}-${d.year}';
  }
}

class _FunctionSection {
  final String title;
  final List<_FuncRow> rows;
  const _FunctionSection(this.title, this.rows);
}

class _FuncRow {
  final String code;
  final String name;
  final int legs;
  final String block;
  const _FuncRow({required this.code, required this.name, required this.legs, required this.block});
}
