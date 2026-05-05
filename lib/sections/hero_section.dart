import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/common_widgets.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback? onViewWork;
  final VoidCallback? onDownloadResume;

  const HeroSection({
    super.key,
    this.onViewWork,
    this.onDownloadResume,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _particleController;

  @override
  void initState() {
    super.initState();
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _particleController.dispose();
    super.dispose();
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final r = Responsive.of(context);
    final heroHeight = size.height.clamp(520.0, double.infinity);

    return SizedBox(
      height: heroHeight,
      width: double.infinity,
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _particleController,
            builder: (_, __) => CustomPaint(
              size: size,
              painter: _OrbPainter(_particleController.value),
            ),
          ),
          CustomPaint(size: size, painter: _GridPainter()),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: r.hPad,
                  vertical: r.val(mobile: 32, tablet: 48, desktop: 64),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: r.isMobile
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.start,
                    children: [
                      FadeInWidget(
                        delay: const Duration(milliseconds: 200),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.success,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Available for work',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppColors.success,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: r.val(mobile: 16, tablet: 20, desktop: 24)),
                      FadeInWidget(
                        delay: const Duration(milliseconds: 400),
                        child: Text(
                          'Hi, I\'m',
                          style: GoogleFonts.inter(
                            fontSize: r.val(mobile: 16, tablet: 18, desktop: 22),
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      FadeInWidget(
                        delay: const Duration(milliseconds: 500),
                        child: AnimatedGradientText(
                          text: PortfolioData.name,
                          fontSize: r.displayFont,
                        ),
                      ),
                      SizedBox(height: r.val(mobile: 10, tablet: 12, desktop: 16)),
                      FadeInWidget(
                        delay: const Duration(milliseconds: 600),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'I\'m a ',
                              style: GoogleFonts.poppins(
                                fontSize: r.heroSubFont,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Flexible(
                              child: AnimatedTextKit(
                                repeatForever: true,
                                animatedTexts: PortfolioData.roles
                                    .map((role) => TypewriterAnimatedText(
                                          role,
                                          textStyle: GoogleFonts.poppins(
                                            fontSize: r.heroSubFont,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.accent,
                                          ),
                                          speed: const Duration(milliseconds: 60),
                                        ))
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: r.val(mobile: 16, tablet: 20, desktop: 24)),
                      FadeInWidget(
                        delay: const Duration(milliseconds: 700),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: Text(
                            'Crafting beautiful, high-performance cross-platform apps '
                            'with Flutter. Passionate about clean code, pixel-perfect '
                            'UI, and delightful user experiences.',
                            textAlign: r.isMobile ? TextAlign.center : TextAlign.left,
                            style: GoogleFonts.inter(
                              fontSize: r.val(mobile: 14, tablet: 15, desktop: 16),
                              color: AppColors.textSecondary,
                              height: 1.8,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: r.val(mobile: 28, tablet: 36, desktop: 40)),
                      FadeInWidget(
                        delay: const Duration(milliseconds: 800),
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: r.isMobile
                              ? WrapAlignment.center
                              : WrapAlignment.start,
                          children: [
                            GlowButton(
                              label: 'View My Work',
                              onTap: widget.onViewWork ?? () {},
                              icon: Icons.arrow_downward_rounded,
                            ),
                            GlowButton(
                              label: 'Download Resume',
                              onTap: widget.onDownloadResume ?? () {},
                              outlined: true,
                              icon: Icons.download_rounded,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: r.val(mobile: 32, tablet: 40, desktop: 48)),
                      FadeInWidget(
                        delay: const Duration(milliseconds: 900),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _SocialIcon(
                              icon: FontAwesomeIcons.github,
                              onTap: () => _launch(PortfolioData.githubUrl),
                            ),
                            const SizedBox(width: 12),
                            _SocialIcon(
                              icon: FontAwesomeIcons.linkedin,
                              onTap: () => _launch(PortfolioData.linkedinUrl),
                            ),
                            const SizedBox(width: 12),
                            _SocialIcon(
                              icon: Icons.mail_outline_rounded,
                              onTap: () =>
                                  _launch('mailto:${PortfolioData.email}'),
                              isMaterial: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Center(child: _ScrollIndicator()),
          ),
        ],
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final dynamic icon;
  final VoidCallback onTap;
  final bool isMaterial;

  const _SocialIcon({
    required this.icon,
    required this.onTap,
    this.isMaterial = false,
  });

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _hovering
                ? AppColors.accent.withOpacity(0.15)
                : AppColors.card,
            border: Border.all(
              color: _hovering ? AppColors.accent : AppColors.border,
            ),
          ),
          child: Center(
            child: widget.isMaterial
                ? Icon(widget.icon as IconData, size: 18,
                    color: _hovering ? AppColors.accent : AppColors.textSecondary)
                : FaIcon(widget.icon as FaIconData, size: 16,
                    color: _hovering ? AppColors.accent : AppColors.textSecondary),
          ),
        ),
      ),
    );
  }
}

class _ScrollIndicator extends StatefulWidget {
  @override
  State<_ScrollIndicator> createState() => _ScrollIndicatorState();
}

class _ScrollIndicatorState extends State<_ScrollIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Opacity(
        opacity: 0.4 + _anim.value * 0.6,
        child: Transform.translate(
          offset: Offset(0, _anim.value * 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Scroll',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.textMuted,
                    letterSpacing: 2,
                  )),
              const SizedBox(height: 6),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textMuted, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrbPainter extends CustomPainter {
  final double progress;
  _OrbPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final r1 = size.shortestSide * 0.45;
    final r2 = size.shortestSide * 0.38;

    paint.shader = RadialGradient(
      colors: [AppColors.accent.withOpacity(0.18), AppColors.accent.withOpacity(0)],
    ).createShader(Rect.fromCircle(
      center: Offset(size.width * 0.85, size.height * 0.2 + 20 * _sin(progress * 6.28)),
      radius: r1,
    ));
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.2 + 20 * _sin(progress * 6.28)),
      r1, paint);

    paint.shader = RadialGradient(
      colors: [AppColors.accentSecondary.withOpacity(0.15), AppColors.accentSecondary.withOpacity(0)],
    ).createShader(Rect.fromCircle(
      center: Offset(size.width * 0.15, size.height * 0.75 + 15 * _cos(progress * 6.28)),
      radius: r2,
    ));
    canvas.drawCircle(
      Offset(size.width * 0.15, size.height * 0.75 + 15 * _cos(progress * 6.28)),
      r2, paint);
  }

  double _sin(double x) =>
      (x % 6.28 < 3.14) ? 1 - x % 3.14 / 1.57 : x % 3.14 / 1.57 - 1;
  double _cos(double x) => _sin(x + 1.57);

  @override
  bool shouldRepaint(_OrbPainter old) => old.progress != progress;
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.border.withOpacity(0.3)
      ..strokeWidth = 0.5;
    const step = 60.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}
