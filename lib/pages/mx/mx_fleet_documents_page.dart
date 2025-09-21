import 'package:flutter/material.dart';


/// MX ▸ Fleet Documents – üstte küçük araç çubuğu, altta boş içerik (maket)
class MxFleetDocumentsPage extends StatelessWidget {
  const MxFleetDocumentsPage({super.key, this.showTopBar = false});
  final bool showTopBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          if (showTopBar) _fakeTopBar(),
          const _Toolbar(),
          const Divider(height: 1),
          // İçerik alanı (şimdilik boş/maket)
          Expanded(
            child: Container(color: Colors.white),
          ),
        ],
      ),
    );
  }

  // Sadece önizleme için; AppShell zaten gerçek TopBar’ı gösteriyor.
  Widget _fakeTopBar() => Container(
        height: 50,
        color: const Color(0xFF1E6BA8),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: const Text('MX ▸ Fleet Documents',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      );
}

/* ----------------------------- üst araç çubuğu ---------------------------- */

class _Toolbar extends StatelessWidget {
  const _Toolbar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFFF4F8FF),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          _iconButton(Icons.airplanemode_active, 'AIRCRAFT', onTap: () {}),
          const SizedBox(width: 12),
          _iconButton(Icons.filter_list, 'FILTER', onTap: () {}),
          const SizedBox(width: 12),
          _iconButton(Icons.notifications, 'NOTIFICATIONS', onTap: () {}),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _iconButton(IconData icon, String label, {VoidCallback? onTap}) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: Colors.black87,
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        side: BorderSide(color: Colors.grey.shade300),
      ),
    );
  }
}
