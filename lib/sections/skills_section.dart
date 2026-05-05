import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/common_widgets.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    return Container(
      color: AppColors.surface.withOpacity(0.4),
      padding: EdgeInsets.symmetric(horizontal: r.hPad, vertical: r.vPad),
      child: Column(
        children: [
          const SectionLabel(label: 'Skills & Expertise'),
          const SizedBox(height: 12),
          Text('Technologies I work with',
              style: GoogleFonts.inter(fontSize: 15, color: AppColors.textMuted)),
          SizedBox(height: r.val(mobile: 40, tablet: 48, desktop: 60)),
          ...PortfolioData.skills.map((category) => Padding(
                padding: const EdgeInsets.only(bottom: 44),
                child: _SkillCategory(category: category),
              )),
        ],
      ),
    );
  }
}

class _SkillCategory extends StatelessWidget {
  final SkillCategory category;
  const _SkillCategory({required this.category});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final useColumns = !r.isMobile; // 2-col on tablet & desktop

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 12),
          Text(category.category,
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
        ]),
        const SizedBox(height: 20),
        if (!useColumns)
          // Mobile: single column list
          Column(
            children: category.skills
                .map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: _SkillBar(skill: s)))
                .toList(),
          )
        else
          // Tablet / Desktop: two-column grid using Rows
          Column(
            children: [
              for (int i = 0; i < category.skills.length; i += 2)
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Row(
                    children: [
                      Expanded(child: _SkillBar(skill: category.skills[i])),
                      const SizedBox(width: 32),
                      if (i + 1 < category.skills.length)
                        Expanded(child: _SkillBar(skill: category.skills[i + 1]))
                      else
                        const Expanded(child: SizedBox()),
                    ],
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

class _SkillBar extends StatefulWidget {
  final Skill skill;
  const _SkillBar({required this.skill});

  @override
  State<_SkillBar> createState() => _SkillBarState();
}

class _SkillBarState extends State<_SkillBar> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _width;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _width = Tween<double>(begin: 0, end: widget.skill.level / 100).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
  }

  void _onVisibility(VisibilityInfo info) {
    if (info.visibleFraction > 0.1 && !_visible) {
      _visible = true;
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _ctrl.forward();
      });
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('skill_${widget.skill.name}'),
      onVisibilityChanged: _onVisibility,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(widget.skill.name,
                    style: GoogleFonts.inter(
                        fontSize: 13,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500)),
              ),
              AnimatedBuilder(
                animation: _width,
                builder: (_, __) => Text(
                  '${(_width.value * 100).round()}%',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 6,
            decoration: BoxDecoration(
                color: AppColors.border, borderRadius: BorderRadius.circular(3)),
            child: AnimatedBuilder(
              animation: _width,
              builder: (_, __) => FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _width.value,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppColors.accentGradient,
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.accent.withOpacity(0.4),
                          blurRadius: 6,
                          offset: const Offset(0, 2))
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
