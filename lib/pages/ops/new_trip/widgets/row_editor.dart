import 'package:flutter/material.dart';

/// Alt kısımda tek satırlık düzenleyici + sağda sarı-siyah uyarı şeritleri.
/// YATAY SCROLL eklendi: header ve data row artık SingleChildScrollView ile sarılı.
class RowEditor extends StatelessWidget {
  const RowEditor({super.key});

  // Kolon genişlikleri (tek noktadan yönetim)
  static const double wAircraft = 120;
  static const double wFlightNo = 110;
  static const double wDate = 140;
  static const double wStd = 90;
  static const double wDep = 120;
  static const double wDest = 120;
  static const double wSta = 90;
  static const double wBlock = 90;
  static const double wCrew = 70;
  static const double wPax = 70;
  static const double wHazard = 120;

  static const double kRowHeight = 40;
  static const double kHeaderHeight = 34;

  // Toplam gerek duyulan genişlik (header ve row için minWidth)
  static const double totalWidth = wAircraft +
      wFlightNo +
      wDate +
      wStd +
      wDep +
      wDest +
      wSta +
      wBlock +
      wCrew +
      wPax +
      wHazard;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ---------- HEADER (yatay kaydırılabilir) ----------
        Container(
          height: kHeaderHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: totalWidth, 
              child: Row(
                children: const [
                  _H('Aircraft', wAircraft),
                  _H('Flight No.', wFlightNo),
                  _H('Date', wDate),
                  _H('STD', wStd),
                  _H('Departure', wDep),
                  _H('Destination', wDest),
                  _H('STA', wSta),
                  _H('Block', wBlock),
                  _H('Crew', wCrew),
                  _H('PAX', wPax),
                  _H('', wHazard),
                ],
              ),
            ),
          ),
        ),

        // ---------- DATA ROW (yatay kaydırılabilir) ----------
        SizedBox(
          height: kRowHeight,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: totalWidth,
              child: Container(
                color: const Color(0xFFF0F8E8),
                child: Row(
                  children: const [
                    _C(_Drop(['?']), wAircraft),
                    _C(_In(), wFlightNo),
                    _C(_In(hint: '13 Sep 2025'), wDate),
                    _C(_In(hint: '--'), wStd),
                    _C(_In(hint: '—'), wDep),
                    _C(_In(hint: '—'), wDest),
                    _C(_In(hint: '--'), wSta),
                    _C(_In(hint: '-/-'), wBlock),
                    _C(_In(hint: '0'), wCrew),
                    _C(_In(hint: '0'), wPax),
                    _C(HazardStripes(width: wHazard - 10, height: 32), wHazard),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/* ================== Yardımcı bileşenler ================== */

class _H extends StatelessWidget {
  const _H(this.label, this.w);
  final String label;
  final double w;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: w,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _C extends StatelessWidget {
  const _C(this.child, this.w);
  final Widget child;
  final double w;
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: w, child: Align(alignment: Alignment.centerLeft, child: child));
  }
}

class _Drop extends StatelessWidget {
  const _Drop(this.items);
  final List<String> items;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: items.first,
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: (_) {},
      ),
    );
  }
}

class _In extends StatelessWidget {
  const _In({this.hint});
  final String? hint;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: TextField(
        decoration: InputDecoration(
          isDense: true,
          hintText: hint,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        ),
      ),
    );
  }
}

/// Siyah-sarı diyagonal şerit uyarısı
class HazardStripes extends StatelessWidget {
  const HazardStripes({super.key, this.width = 96, this.height = 32});
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _HazardPainter(),
    );
  }
}

class _HazardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final black = Paint()..color = const Color(0xFF222222);
    final yellow = Paint()..color = const Color(0xFFFFD740);
    const stripe = 14.0;

    for (double x = -size.height; x < size.width + size.height; x += stripe * 2) {
      final p1 = Path()
        ..moveTo(x, 0)
        ..lineTo(x + stripe, 0)
        ..lineTo(x + stripe - size.height, size.height)
        ..lineTo(x - size.height, size.height)
        ..close();
      canvas.drawPath(p1, black);

      final p2 = Path()
        ..moveTo(x + stripe, 0)
        ..lineTo(x + 2 * stripe, 0)
        ..lineTo(x + 2 * stripe - size.height, size.height)
        ..lineTo(x + stripe - size.height, size.height)
        ..close();
      canvas.drawPath(p2, yellow);
    }

    final border = Paint()
      ..color = Colors.black.withOpacity(.35)
      ..style = PaintingStyle.stroke;
    canvas.drawRect(Offset.zero & size, border);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
