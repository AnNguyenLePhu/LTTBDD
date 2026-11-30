import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;

// Chỉ bật một khối có void main() mỗi lần.
// Đặt  và  quanh khối đang bật, rồi bỏ hai dấu đó ở khối muốn chạy.

void runDemo(
  Widget body, {
  Color? backgroundColor,
  PreferredSizeWidget? appBar,
}) {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: appBar,
        backgroundColor: backgroundColor,
        body: body,
      ),
    ),
  );
}

// Bài tập buổi 4 – Profile
void main() {
  runDemo(const ProfilePage(), backgroundColor: const Color(0xFFF8FAFC));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF475569);
  static const line = Color(0xFFE2E8F0);
  static const email = 'alex.rivers@email.com';
  static const phone = '+81 (90) 1234-5678';

  Future<void> _copy(BuildContext context, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Copied to clipboard')));
  }

  Future<void> _back(BuildContext context) async {
    if (await Navigator.of(context).maybePop() || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('You are on the profile page')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 44, 24, 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _headerButton(Icons.arrow_back_ios_new, 'Back', () {
                        _back(context);
                      }),
                      const Text(
                        'Profile',
                        style: TextStyle(
                          color: ink,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      _headerButton(Icons.share, 'Share', () {
                        _copy(
                          context,
                          'Alex Rivers · Lead Mobile Engineer · $email',
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Column(
                    spacing: 8,
                    children: [
                      SizedBox.square(
                        dimension: 140,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: line, width: 3),
                              ),
                              child: Center(
                                child: ClipOval(
                                  child: Image.asset(
                                    'images/buoi_4/avatar.png',
                                    width: 128,
                                    height: 128,
                                    fit: BoxFit.cover,
                                    semanticLabel: 'Alex Rivers',
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 6,
                              bottom: 6,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0284C7),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 16,
                                  semanticLabel: 'Verified',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 29,
                        child: Text(
                          'Alex Rivers',
                          style: TextStyle(
                            color: ink,
                            fontSize: 24,
                            height: 29 / 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 18,
                        child: Text(
                          'Lead Mobile Engineer',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 15,
                            height: 18 / 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Container(
                        width: 134,
                        height: 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          border: Border.all(color: line),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.location_on, color: muted, size: 14),
                            SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                'Tokyo, Japan',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: muted,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    height: 78,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0E0F172A),
                          blurRadius: 18,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Row(
                      children: [
                        Expanded(child: _ProfileStat('148', 'Projects')),
                        SizedBox(
                          height: 28,
                          child: VerticalDivider(width: 1, color: line),
                        ),
                        Expanded(child: _ProfileStat('9 Yrs', 'Experience')),
                        SizedBox(
                          height: 28,
                          child: VerticalDivider(width: 1, color: line),
                        ),
                        Expanded(child: _ProfileStat('4.9', 'Rating')),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _heading('About Me'),
                  const SizedBox(height: 8),
                  const Text(
                    'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building '
                    'high-performance cross-platform applications. Focused on elegant architecture, '
                    'intuitive UX, and design systems.',
                    style: TextStyle(color: muted, fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  _heading('Skills & Expertise'),
                  const SizedBox(height: 10),
                  const Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _SkillPill(
                        Icons.flutter_dash,
                        'Flutter',
                        92,
                        Color(0xFFE0F2FE),
                        Color(0xFF0369A1),
                      ),
                      _SkillPill(
                        Icons.code,
                        'Dart',
                        78,
                        Color(0xFFDCFCE7),
                        Color(0xFF15803D),
                      ),
                      _SkillPill(
                        Icons.layers,
                        'Clean Arch',
                        120,
                        Color(0xFFFFE4E6),
                        Color(0xFFBE123C),
                      ),
                      _SkillPill(
                        Icons.design_services,
                        'UI/UX',
                        87,
                        Color(0xFFF3E8FF),
                        Color(0xFF7E22CE),
                      ),
                      _SkillPill(
                        Icons.local_fire_department,
                        'Firebase',
                        105,
                        Color(0xFFFEF3C7),
                        Color(0xFFB45309),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _heading('Featured Projects'),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Expanded(
                        child: _ProjectCard(
                          'E-Shop Flutter',
                          'Mobile App • 2026',
                          'project_eshop.png',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _ProjectCard(
                          'Crypto Vault',
                          'Finance • Clean Arch',
                          'project.png',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  const SizedBox(height: 24),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0E0F172A),
                          offset: Offset(0, 4),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.white,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: line),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 1,
                          vertical: 2,
                        ),
                        child: Column(
                          children: [
                            _contactRow(
                              Icons.alternate_email,
                              'Contact Information',
                              bold: true,
                              onTap: () {
                                showDialog<void>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('Contact Information'),
                                    content: const SelectableText(
                                      '$email\n$phone',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: const Text('Close'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const Divider(height: 1, color: Color(0xFFF1F5F9)),
                            _contactRow(
                              Icons.email,
                              email,
                              onTap: () => _copy(context, email),
                            ),
                            const Divider(height: 1, color: Color(0xFFF1F5F9)),
                            _contactRow(
                              Icons.phone,
                              phone,
                              onTap: () => _copy(context, phone),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerButton(IconData icon, String label, VoidCallback onPressed) {
    return SizedBox.square(
      dimension: 48,
      child: IconButton(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon, size: 19),
        style: IconButton.styleFrom(
          foregroundColor: ink,
          backgroundColor: Colors.white,
          side: const BorderSide(color: line),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _heading(String title) => SizedBox(
    height: 21,
    child: Text(
      title,
      style: const TextStyle(
        color: ink,
        fontSize: 17,
        height: 21 / 17,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _contactRow(
    IconData icon,
    String title, {
    bool bold = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: muted),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: bold ? ink : muted,
                  fontSize: 14,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, size: 18, color: muted),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat(this.value, this.label);
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: ProfilePage.ink,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: ProfilePage.muted, fontSize: 12),
        ),
      ],
    );
  }
}

class _SkillPill extends StatelessWidget {
  const _SkillPill(
    this.icon,
    this.label,
    this.width,
    this.background,
    this.foreground,
  );
  final IconData icon;
  final String label;
  final double width;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: foreground, size: 16),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: foreground,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard(this.title, this.subtitle, this.image);
  final String title;
  final String subtitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 145,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: ProfilePage.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              'images/buoi_4/$image',
              height: 85,
              fit: BoxFit.cover,
              semanticLabel: title,
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: ProfilePage.ink,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: ProfilePage.muted,
                      fontSize: 12,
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
}
