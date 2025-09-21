import 'package:flutter/material.dart';

class SettingsAdminPage extends StatelessWidget {
  const SettingsAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFFF2F6FA),
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: const [
            _Section(
              title: 'SYSTEM',
              items: [
                _Tile('Manage Leon\nAccount', Icons.person_pin),
                _Tile('Privileges', Icons.admin_panel_settings),
                _Tile('General Settings', Icons.settings_applications),
                _Tile('Flight Editing', Icons.flight_takeoff),
                _Tile('Journey Log', Icons.assignment_turned_in),
                _Tile('Checklist\nConfiguration', Icons.fact_check),
                _Tile('Flight Tags', Icons.local_offer),
                _Tile('Flight Notifications', Icons.notification_important),
                _Tile('Checklist\nNotifications', Icons.checklist),
                _Tile('Documents Setup', Icons.folder_open),
                _Tile('Add-ons', Icons.extension),
                _Tile('API Keys', Icons.vpn_key),
                _Tile('Email Templates', Icons.email),
                _Tile('Delete Data', Icons.delete_forever),
              ],
            ),
            _Section(
              title: 'GENERAL SETTINGS',
              items: [
                _Tile('Users', Icons.group),
                _Tile('Documents Manager', Icons.file_copy),
                _Tile('Mailboxes', Icons.mark_email_unread),
                _Tile('SSIM / ASM', Icons.send),
                _Tile('Handling Request', Icons.directions_boat),
                _Tile('Owner Board', Icons.dashboard_customize),
              ],
            ),
            _Section(
              title: 'FLEET',
              items: [
                _Tile('Fleet', Icons.airplanemode_active),
                _Tile('Aircraft Crew\nPositions', Icons.groups_3),
                _Tile('Fleet Documents\nSetup', Icons.feed),
                _Tile('Schedule Changes\nSummary', Icons.swap_horiz),
                _Tile('Insurance', Icons.verified_user),
              ],
            ),
            _Section(
              title: 'CREW',
              items: [
                _Tile('Duties Setup', Icons.playlist_add_check),
                _Tile('Ratings', Icons.stars),
                _Tile('FTL Settings', Icons.bedtime),
                _Tile('Per Diems\nDefinitions', Icons.payments),
                _Tile('Crew Currency', Icons.refresh),
                _Tile('Crew Certificates', Icons.assignment_ind),
              ],
            ),
            _Section(
              title: 'SECURITY',
              items: [
                _Tile('Login History', Icons.lock_open),
                _Tile('Audit Logs', Icons.fact_check_outlined),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------- section & tile bileşenleri ---------- */

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.items});
  final String title;
  final List<_Tile> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
        side: BorderSide(color: Colors.blueGrey.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                  color: Colors.blueGrey.shade700,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                )),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, c) {
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 180, // kutuların en fazla genişliği
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                  ),
                  itemBuilder: (_, i) => items[i],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.label, this.icon);
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // TODO: her kutu için ayrı sayfaya yönlendirme bağlanabilir
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Open: $label')),
        );
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.blueGrey.shade100),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: const Color(0xFF1E6BA8)),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
