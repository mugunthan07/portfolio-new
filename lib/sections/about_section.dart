import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/common_widgets.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.hPad, vertical: r.vPad),
      child: Column(
        children: [
          const FadeInWidget(child: SectionLabel(label: 'About Me')),
          SizedBox(height: r.val(mobile: 40, tablet: 48, desktop: 60)),
          r.isMobile
              ? Column(children: [_AboutText(), const SizedBox(height: 48), _StatsRow()])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 3, child: _AboutText()),
                    SizedBox(width: r.isTablet ? 48 : 80),
                    Expanded(flex: 2, child: _StatsColumn()),
                  ],
                ),
        ],
      ),
    );
  }
}

class _AboutText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    return FadeInWidget(
      delay: const Duration(milliseconds: 200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (b) => AppColors.accentGradient.createShader(b),
            child: Text(
              'Passionate Developer.\nCreative Thinker.',
              style: GoogleFonts.poppins(
                fontSize: r.sectionHeadFont,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ...PortfolioData.about.split('\n\n').map(
                (para) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    para.trim(),
                    style: GoogleFonts.inter(
                      fontSize: r.bodyFont,
                      color: AppColors.textSecondary,
                      height: 1.9,
                    ),
                  ),
                ),
              ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: [
              _InfoItem(icon: Icons.location_on_outlined, text: PortfolioData.location),
              _InfoItem(icon: Icons.email_outlined, text: PortfolioData.email),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.accent),
        const SizedBox(width: 8),
        Flexible(
          child: Text(text,
              style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
        ),
      ],
    );
  }
}

class _StatsColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      _StatCard(value: '3+', label: 'Years of\nExperience'),
      const SizedBox(height: 16),
      _StatCard(value: '10+', label: 'Projects\nCompleted'),
      const SizedBox(height: 16),
      _StatCard(value: '50K+', label: 'Users\nImpacted'),
    ]);
  }
}

class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: _StatCard(value: '3+', label: 'Years')),
      const SizedBox(width: 12),
      Expanded(child: _StatCard(value: '10+', label: 'Projects')),
      const SizedBox(width: 12),
      Expanded(child: _StatCard(value: '50K+', label: 'Users')),
    ]);
  }
}

class _StatCard extends StatefulWidget {
  final String value;
  final String label;
  const _StatCard({required this.value, required this.label});

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final pad = r.val(mobile: 16.0, tablet: 20.0, desktop: 28.0);
    final numFont = r.val(mobile: 28.0, tablet: 34.0, desktop: 40.0);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(pad),
        decoration: BoxDecoration(
          color: _hovering ? AppColors.cardHover : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovering ? AppColors.accent.withOpacity(0.5) : AppColors.border),
          boxShadow: _hovering
              ? [BoxShadow(color: AppColors.accent.withOpacity(0.1), blurRadius: 30)]
              : [],
        ),
        child: Column(children: [
          ShaderMask(
            shaderCallback: (b) => AppColors.accentGradient.createShader(b),
            child: Text(widget.value,
                style: GoogleFonts.poppins(
                  fontSize: numFont, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
          const SizedBox(height: 8),
          Text(widget.label,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary, height: 1.5)),
        ]),
      ),
    );
  }
}
