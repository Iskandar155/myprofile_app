import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00D9FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String profileImage = 'assets/izz.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF111738), Color(0xFF071426), Color(0xFF151026)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned.fill(child: DigitalBackground()),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cardWidth = math.min(constraints.maxWidth - 24, 430.0);

                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SizedBox(
                          width: cardWidth,
                          child: const ProfileCard(),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF13E5FF), Color(0xFF7B4DFF), Color(0xFFFF7A21)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D9FF).withValues(alpha: 0.24),
            blurRadius: 28,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        decoration: BoxDecoration(
          color: const Color(0xE60B1430),
          borderRadius: BorderRadius.circular(21),
        ),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ProfileHeader(),
            SizedBox(height: 11),
            InfoChipRow(),
            SizedBox(height: 11),
            ContactPanel(),
            SizedBox(height: 11),
            FavouritePanel(),
            SizedBox(height: 11),
            AboutPanel(),
          ],
        ),
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 350;

        if (isNarrow) {
          return const Column(
            children: [
              GlowingAvatar(),
              SizedBox(height: 10),
              NameBlock(centerText: true),
            ],
          );
        }

        return const Row(
          children: [
            GlowingAvatar(),
            SizedBox(width: 12),
            Expanded(child: NameBlock()),
          ],
        );
      },
    );
  }
}

class GlowingAvatar extends StatelessWidget {
  const GlowingAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 92,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const SweepGradient(
          colors: [
            Color(0xFF13E5FF),
            Color(0xFF744CFF),
            Color(0xFFFF7A21),
            Color(0xFF13E5FF),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF13E5FF).withValues(alpha: 0.42),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: const CircleAvatar(
        backgroundColor: Color(0xFFEAF3FF),
        backgroundImage: AssetImage('assets/izz.jpg'),
      ),
    );
  }
}

class NameBlock extends StatelessWidget {
  const NameBlock({super.key, this.centerText = false});

  final bool centerText;

  @override
  Widget build(BuildContext context) {
    final align = centerText ? TextAlign.center : TextAlign.left;

    return Column(
      crossAxisAlignment: centerText
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          'MOHAMAD ISKANDAR\nBIN MD JAEH',
          textAlign: align,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            height: 0.95,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'STUDENT',
          textAlign: align,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: const Color(0xFFD7E8FF),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class InfoChipRow extends StatelessWidget {
  const InfoChipRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: InfoChip(
            icon: Icons.calendar_month_outlined,
            title: 'Date of Birth',
            value: '11 MARCH 2004',
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: InfoChip(
            icon: Icons.location_on_outlined,
            title: 'Location',
            value: 'JOHOR, MALAYSIA',
          ),
        ),
      ],
    );
  }
}

class InfoChip extends StatelessWidget {
  const InfoChip({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF111E42),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF234B80)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFFFA53A), size: 21),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: const Color(0xFF16D9FF),
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ContactPanel extends StatelessWidget {
  const ContactPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return const ActionIconPanel(
      title: 'CONNECT WITH IZZ',
      subtitle: 'Tap an icon to reveal the detail',
      children: [
        ActionIcon(
          icon: Icons.email_outlined,
          title: 'Email',
          details: [
            'm.iskndr@icloud.com',
          ],
          colors: [Color(0xFF10D7FF), Color(0xFF3975FF)],
        ),
        ActionIcon(
          icon: Icons.phone_outlined,
          title: 'Phone',
          details: ['+60 17-712 0713'],
          colors: [Color(0xFFFFA53A), Color(0xFFFF5C35)],
        ),
        ActionIcon(
          icon: Icons.photo_camera_outlined,
          title: 'Instagram',
          details: ['@iskndrr15', 'https://www.instagram.com/iskndrr15/'],
          colors: [Color(0xFFFF4EA3), Color(0xFF7B4DFF)],
        ),
      ],
    );
  }
}

class ActionIconPanel extends StatelessWidget {
  const ActionIconPanel({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF111E42), Color(0xFF151137)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF213B70)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D9FF).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 22,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF13E5FF), Color(0xFFFFA53A)],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: const Color(0xFFFFA53A),
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: const Color(0xFFAFC2E8),
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              runSpacing: 10,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class ActionIcon extends StatelessWidget {
  const ActionIcon({
    super.key,
    required this.icon,
    required this.title,
    required this.details,
    required this.colors,
  });

  final IconData icon;
  final String title;
  final List<String> details;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Tap to show $title',
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => showDetailDialog(context, title: title, details: details),
        child: SizedBox(
          width: 76,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Ink(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colors.first.withValues(alpha: 0.3),
                      blurRadius: 16,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 23),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFFD9E6FF),
                  fontWeight: FontWeight.w800,
                  height: 1.05,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactItem extends StatelessWidget {
  const ContactItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ActionIcon(
      icon: icon,
      title: title,
      details: [value],
      colors: const [Color(0xFF10D7FF), Color(0xFF3975FF)],
    );
  }
}

class FavouritePanel extends StatelessWidget {
  const FavouritePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return const ActionIconPanel(
      title: 'FAVOURITES',
      subtitle: 'Music link and sports list',
      children: [
        ActionIcon(
          icon: Icons.music_note_outlined,
          title: 'Favourite Music',
          details: [
            'Music link:',
            'https://youtu.be/YQ-qToZUybM?si=t4n2SEYQctYd2K0r',
          ],
          colors: [Color(0xFF7B4DFF), Color(0xFFFF4EA3)],
        ),
        ActionIcon(
          icon: Icons.sports_soccer_outlined,
          title: 'Favourite Sports',
          details: ['Futsal', 'Volleyball', 'Soccer'],
          colors: [Color(0xFF27D17F), Color(0xFF10D7FF)],
        ),
      ],
    );
  }
}

void showDetailDialog(
  BuildContext context, {
  required String title,
  required List<String> details,
}) {
  showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: const Color(0xFF101A39),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFFFFA53A),
            fontWeight: FontWeight.w900,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: details
              .map((detail) => DetailText(detail: detail))
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      );
    },
  );
}

class DetailText extends StatelessWidget {
  const DetailText({super.key, required this.detail});

  final String detail;

  bool get isLink =>
      detail.startsWith('https://') ||
      detail.startsWith('http://') ||
      detail.startsWith('mailto:');

  String get displayText {
    if (detail.startsWith('mailto:')) {
      return 'Send email';
    }

    return detail;
  }

  @override
  Widget build(BuildContext context) {
    if (!isLink) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: SelectableText(
          detail,
          style: const TextStyle(
            color: Color(0xFFD9E6FF),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => openLink(detail),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            displayText,
            style: const TextStyle(
              color: Color(0xFF12E5FF),
              fontSize: 16,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> openLink(String url) async {
  final uri = Uri.parse(url);

  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $url');
  }
}

class AboutPanel extends StatelessWidget {
  const AboutPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF101A39),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF213B70)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline,
                color: Color(0xFFFFA53A),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'ABOUT ME / BIO',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: const Color(0xFFFFA53A),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            'I am a Semester 6 Software Engineering student at UPSI. '
            'I enjoy sports and gaming.I have a great love for driving and exploring new places.',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: const Color(0xFFD9E6FF),
              height: 1.3,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class DigitalBackground extends StatelessWidget {
  const DigitalBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: DigitalBackgroundPainter());
  }
}

class DigitalBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cyanPaint = Paint()
      ..color = const Color(0xFF0FE8FF).withValues(alpha: 0.24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final orangePaint = Paint()
      ..color = const Color(0xFFFF922E).withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (var i = 0; i < 7; i++) {
      final x = size.width * ((i * 0.19 + 0.08) % 1);
      final y = size.height * ((i * 0.17 + 0.1) % 1);
      canvas.drawCircle(Offset(x, y), 4 + (i % 3) * 2, cyanPaint);
    }

    for (var i = 0; i < 5; i++) {
      final x = size.width * ((i * 0.23 + 0.18) % 1);
      final y = size.height * ((i * 0.21 + 0.22) % 1);
      canvas.drawCircle(Offset(x, y), 3 + (i % 2) * 2, orangePaint);
    }

    final leafPaint = Paint()
      ..color = const Color(0xFF3FB76E).withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    _drawLeaves(canvas, Offset(22, size.height - 55), -0.85, leafPaint);
    _drawLeaves(canvas, Offset(size.width - 22, 70), 2.25, leafPaint);
  }

  void _drawLeaves(Canvas canvas, Offset origin, double angle, Paint paint) {
    final stemEnd = origin + Offset(math.cos(angle), math.sin(angle)) * 95;
    canvas.drawLine(origin, stemEnd, paint);

    for (var i = 1; i <= 5; i++) {
      final distance = i * 16.0;
      final base = origin + Offset(math.cos(angle), math.sin(angle)) * distance;
      final leftAngle = angle - 0.75;
      final rightAngle = angle + 0.75;
      canvas.drawLine(
        base,
        base + Offset(math.cos(leftAngle), math.sin(leftAngle)) * 18,
        paint,
      );
      canvas.drawLine(
        base,
        base + Offset(math.cos(rightAngle), math.sin(rightAngle)) * 18,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
